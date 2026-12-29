#!/usr/bin/env sh

APP_HOME=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
CLASSPATH=$APP_HOME/gradle/wrapper/gradle-wrapper.jar
JAVA_EXEC=java
if [ -n "$JAVA_HOME" ]; then
  JAVA_EXEC=$JAVA_HOME/bin/java
fi

exec "$JAVA_EXEC" -Dorg.gradle.appname=gradlew \
    -classpath "$CLASSPATH" \
    org.gradle.wrapper.GradleWrapperMain "$@"
