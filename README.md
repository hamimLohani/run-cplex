# Run CPLEX

A simple bash script to compile and run Java programs that use IBM CPLEX optimization library.

## Prerequisites

- **Java Development Kit (JDK)**: Make sure you have Java installed and `javac` and `java` are available in your PATH.
- **IBM CPLEX Studio Community Edition**: Download and install from [IBM Academic Initiative](https://www.ibm.com/academic/home). The script expects CPLEX to be installed at:
  - JAR file: `/Users/<user_name>/Applications/CPLEX_Studio_Community2212/cplex/lib/cplex.jar`
  - Native libraries: `/Users/<user_name>/Applications/CPLEX_Studio_Community2212/cplex/bin/arm64_osx`
- You have to set the Path
    - CPLEX_JAR (line 15)
    ```bash
        /Users/<user_name>/Applications/CPLEX_Studio_Community2212/cplex/lib/cplex.jar
    ```
    - CPLEX_LIB_PATH (line 16)
    ```bash
        /Users/<user_name>/Applications/CPLEX_Studio_Community2212/cplex/bin/arm64_osx
    ```
## Usage

```bash
./run-cplex.sh <java_file>
```

### Example

```bash
./run-cplex.sh MyOptimizationProblem.java
```

## What it does

1. **Validates input**: Checks if a Java file is provided and exists
2. **Verifies CPLEX installation**: Ensures CPLEX JAR and native libraries are accessible
3. **Compiles**: Uses `javac` to compile the Java file with CPLEX in classpath
4. **Runs**: Executes the compiled class with proper classpath and library path settings

## Configuration

If CPLEX is installed in a different location, edit the script and update these variables:
- `CPLEX_JAR`: Path to `cplex.jar`
- `CPLEX_LIB_PATH`: Path to native library directory

## Requirements for Java files

Your Java program should:
- Have a `main` method
- Import CPLEX classes as needed (e.g., `import ilog.cplex.*;`)
- Be compatible with the installed CPLEX version

## Troubleshooting

- **"cplex.jar not found"**: Update the `CPLEX_JAR` path in the script
- **"CPLEX library path not found"**: Update the `CPLEX_LIB_PATH` path in the script
- **Compilation errors**: Check your Java syntax and CPLEX imports
- **Runtime errors**: Ensure native libraries are accessible and compatible with your system