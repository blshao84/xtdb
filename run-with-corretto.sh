#!/bin/bash
# Run XTDB commands with Amazon Corretto 23
export JAVA_HOME="/Library/Java/JavaVirtualMachines/amazon-corretto-23.jdk/Contents/Home" 
export PATH="$JAVA_HOME/bin:$PATH"

# Run the command passed as arguments
exec "$@"
