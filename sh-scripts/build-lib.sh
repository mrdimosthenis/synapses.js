#!/usr/bin/env sh
set -eu

SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)
cd "$SCRIPT_DIR/.."

cd scala-synapses
sbt fullLinkJS
cd ..

SCALA_VERSION=$(sed -n 's/^val scala3Version = "\([^"]*\)".*/\1/p' scala-synapses/build.sbt | head -n 1)
if [ -z "$SCALA_VERSION" ]; then
  echo "Could not determine scala3Version from scala-synapses/build.sbt" >&2
  exit 1
fi

MAIN_JS="scala-synapses/target/scala-${SCALA_VERSION}/synapses-opt/main.js"
if [ ! -f "$MAIN_JS" ]; then
  echo "Expected Scala.js output not found: $MAIN_JS" >&2
  exit 1
fi

cat "$MAIN_JS" > synapses/src/main.js
printf '\nmodule.exports = {CodecJsObj: CodecJsObj, NetJsObj: NetJsObj, StatsJs: StatsJs, FunJs: FunJs, CodecJs: CodecJs, NetJs: NetJs}\n' >> synapses/src/main.js
