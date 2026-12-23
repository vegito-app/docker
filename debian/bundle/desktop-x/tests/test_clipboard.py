#!/usr/bin/env python3
"""Clipboard contract tests; no graphical server or clipboard access needed."""
import os
from pathlib import Path
import socket
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
PAYLOAD = b"clipboard\nsecond line\n"
MOCK = """#!/bin/sh
echo "${0##*/} $*" >> "$CALLS"
case "${0##*/}:$*" in
    wl-copy:*|xclip:*\\ -in*) /bin/cat > "$CAPTURE" ;;
    *) printf 'clipboard\\nsecond line\\n' ;;
esac
exit "${MOCK_STATUS:-0}"
"""


class ClipboardTest(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory(dir="/tmp")
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        self.bin = self.root / "bin"
        self.bin.mkdir()
        for name in ("wl-copy", "wl-paste", "xclip"):
            p = self.bin / name
            p.write_text(MOCK)
            p.chmod(0o755)
        self.env = {
            "PATH": str(self.bin),
            "XDG_RUNTIME_DIR": str(self.root),
            "WAYLAND_DISPLAY": "wayland-1",
            "DISPLAY": ":1",
            "CALLS": str(self.root / "calls"),
            "CAPTURE": str(self.root / "capture"),
        }

    def start_wayland(self):
        sock = socket.socket(socket.AF_UNIX)
        self.addCleanup(sock.close)
        try:
            sock.bind(str(self.root / "wayland-1"))
        except PermissionError as exc:
            self.skipTest(f"Unix socket creation denied by execution environment: {exc}")

    def invoke(self, name, *args):
        return subprocess.run(
            [str(ROOT / "bin" / name), *args],
            env=self.env, input=PAYLOAD, capture_output=True,
        )

    def calls(self):
        p = self.root / "calls"
        return p.read_text().splitlines() if p.exists() else []

    def test_x11_when_wayland_socket_is_missing(self):
        self.assertEqual(self.invoke("pbcopy").returncode, 0)
        self.assertEqual((self.root / "capture").read_bytes(), PAYLOAD)
        self.assertEqual(self.invoke("pbpaste").stdout, PAYLOAD)
        self.assertEqual(self.calls(), [
            "xclip -selection clipboard -in",
            "xclip -selection clipboard -out",
        ])

    def test_wayland_socket_selects_wayland_even_with_xwayland(self):
        self.start_wayland()
        self.assertEqual(self.invoke("pbcopy").returncode, 0)
        self.assertEqual((self.root / "capture").read_bytes(), PAYLOAD)
        self.assertEqual(self.invoke("pbpaste").stdout, PAYLOAD)
        self.assertEqual(self.calls(), ["wl-copy ", "wl-paste --no-newline"])

    def test_absolute_wayland_socket(self):
        self.start_wayland()
        self.env["WAYLAND_DISPLAY"] = str(self.root / "wayland-1")
        del self.env["XDG_RUNTIME_DIR"]
        self.assertEqual(self.invoke("pbpaste").returncode, 0)
        self.assertEqual(self.calls(), ["wl-paste --no-newline"])

    def test_headless_fails_without_calling_backend(self):
        del self.env["DISPLAY"]
        for name in ("pbcopy", "pbpaste"):
            result = self.invoke(name)
            self.assertNotEqual(result.returncode, 0)
            self.assertIn(b"No graphical clipboard available", result.stderr)
        self.assertEqual(self.calls(), [])

    def test_backend_error_is_not_retried_after_consuming_stdin(self):
        self.start_wayland()
        self.env["MOCK_STATUS"] = "7"
        self.assertEqual(self.invoke("pbcopy").returncode, 7)
        self.assertEqual(self.calls(), ["wl-copy "])

    def test_missing_wayland_utility_falls_back_to_x11(self):
        self.start_wayland()
        (self.bin / "wl-paste").unlink()
        self.assertEqual(self.invoke("pbpaste").stdout, PAYLOAD)
        self.assertEqual(self.calls(), ["xclip -selection clipboard -out"])


if __name__ == "__main__":
    unittest.main()
