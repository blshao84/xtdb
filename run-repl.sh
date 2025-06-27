#!/bin/bash
# Run XTDB REPL with Amazon Corretto 23
export JAVA_HOME="/Library/Java/JavaVirtualMachines/amazon-corretto-23.jdk/Contents/Home" 
export PATH="$JAVA_HOME/bin:$PATH"

# Start a REPL with the dev profile
cd dev
exec lein repl
