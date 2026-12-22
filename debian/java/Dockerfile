FROM debian

ENV JAVA_HOME=/opt/java/openjdk
COPY --from=temurin /opt/java/openjdk/ /opt/java/openjdk/
ENV PATH="${JAVA_HOME}/bin:${PATH}"

RUN java -XshowSettings:properties -version 2>&1 | grep -Eq 'java.specification.version = 25$' \
    && javac -version | grep -Eq '^javac 25([.]|$)'
