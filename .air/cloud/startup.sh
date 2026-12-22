#!/usr/bin/env bash
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"

# Build in the background so task sessions can begin while caches are refreshed.
(
  if ! command -v java >/dev/null 2>&1 || ! command -v javac >/dev/null 2>&1; then
    echo 'Installing JDK 17...'
    sudo apt-get update
    sudo apt-get install -y openjdk-17-jdk
  fi
  echo 'Building the application and warming Gradle and Kotlin/JS caches...'
  ./gradlew --no-daemon --max-workers=2 -Dkotlin.daemon.jvm.options=-Xmx2g :server:shadowJar
  echo 'Starting the application on port 8080...'
  exec java -jar server/build/libs/server-all.jar
) > /tmp/tickettoride-startup.log 2>&1 &
app_pid=$!

healthcheck() {
  while true; do
    if curl --noproxy '*' -fsS http://127.0.0.1:8080/ | grep -qi 'client.js' && curl --noproxy '*' -fsS -o /dev/null http://127.0.0.1:8080/client.js; then
      echo 'Application and client bundle are ready on port 8080.'
      return 0
    fi
    if ! kill -0 "$app_pid" 2>/dev/null; then
      echo 'Application build or server failed:' >&2
      cat /tmp/tickettoride-startup.log >&2
      return 1
    fi
    echo 'Waiting for application build and server; see /tmp/tickettoride-startup.log.'
    sleep 5
  done
}

if [ "${AIR_STARTUP_MODE:-}" = warmup ]; then
  healthcheck
fi
