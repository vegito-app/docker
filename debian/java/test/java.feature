Feature: Java 25 for the local development images
  Scenario: Replicate the upstream JDK independently
    When DockerSphere builds the dockerhub mirror for Temurin
    Then the private mirror contains the JDK for linux/amd64 and linux/arm64

  Scenario: Build the Java runtime for vegito-local
    Given the private Temurin mirror has been populated
    When vegito-local-ci builds the Trixie Java image
    Then the JDK source is the private mirror
    And the runtime inherits the Vegito Trixie Debian user and entrypoint
    And java and javac report major version 25
    And the private image is tagged with the release version and latest
