#!/bin/sh
# Gradle start up script for UN*X

APP_NAME="Gradle"
APP_BASE_NAME=$(basename "$0")
APP_HOME=$(cd "$(dirname "$0")" && pwd -P)

DEFAULT_JVM_OPTS='"-Xmx64m" "-Xms64m"'

die() { echo; echo "ERROR: $*"; echo; exit 1; }

if [ "$APP_HOME" = "" ] ; then
    APP_HOME=$(pwd -P)
fi

CLASSPATH=$APP_HOME/gradle/wrapper/gradle-wrapper.jar

# Java bul
if [ -n "$JAVA_HOME" ] ; then
    JAVACMD=$JAVA_HOME/bin/java
elif command -v java >/dev/null 2>&1; then
    JAVACMD=java
else
    die "JAVA_HOME is not set and no 'java' command could be found."
fi

exec "$JAVACMD" $DEFAULT_JVM_OPTS $JAVA_OPTS $GRADLE_OPTS \
    "-Dorg.gradle.appname=$APP_BASE_NAME" \
    -classpath "$CLASSPATH" org.gradle.wrapper.GradleWrapperMain "$@"
