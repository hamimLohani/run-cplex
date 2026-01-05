#!/bin/bash

if [ $# -eq 0 ]; then
    echo "Error: Enter a file name."
    exit 1
fi

FILE_NAME="$1"

if [ ! -f "$FILE_NAME" ]; then
    echo "Error: File not found: $FILE_NAME"
    exit 1
fi

CPLEX_JAR="/Users/Inz_mac/Applications/CPLEX_Studio_Community2212/cplex/lib/cplex.jar"
CPLEX_LIB_PATH="/Users/Inz_mac/Applications/CPLEX_Studio_Community2212/cplex/bin/arm64_osx"

if [ ! -f "$CPLEX_JAR" ]; then
    echo "Error: cplex.jar not found at: $CPLEX_JAR"
    echo "Please edit 'run.sh' and update the CPLEX_JAR path."
    exit 1
fi

if [ ! -d "$CPLEX_LIB_PATH" ]; then
    echo "Warning: CPLEX library path not found at: $CPLEX_LIB_PATH"
    echo "The application might fail if it cannot find native libraries."
fi

mkdir -p bin

echo "Compiling sources..."
javac -d bin -cp ".:$CPLEX_JAR" \
    "$FILE_NAME"

if [ $? -ne 0 ]; then
    echo "Compilation failed."
    exit 1
fi

echo "✅ Compilation successful."
# Extract class name from file name (remove .java extension)
CLASS_NAME=$(basename "$FILE_NAME" .java)

echo "🚀 Running class: $CLASS_NAME"
echo -e "------------------------------------------------\n"
java --enable-native-access=ALL-UNNAMED -cp "bin:$CPLEX_JAR" -Djava.library.path="$CPLEX_LIB_PATH" "$CLASS_NAME"
