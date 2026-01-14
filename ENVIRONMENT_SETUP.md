# Environment Setup Guide

## Android Build Requirements

This project uses **Gradle 8.14** and **Android Gradle Plugin 8.11.1**, which require a minimum of **Java 17**.

### Error: "Dependency requires at least JVM runtime version 11"
If you see this error, it means your `JAVA_HOME` is pointing to an older Java version (likely Java 8).

### Solution: Install JDK 17

1.  **Download**: Visit [Adoptium (Eclipse Temurin)](https://adoptium.net/) and download **JDK 17 LTS** for Windows.
2.  **Install**: Run the installer. **Important**: Select the option to "Add to PATH" or "Set JAVA_HOME".
3.  **Verify**:
    Open a new PowerShell window and run:
    ```powershell
    java -version
    ```
    It should display version `17.0.x`.

4.  **Restart**: Restart your code editor (VS Code / Android Studio) to pick up the new environment variables.

5.  **Run**:
    ```powershell
    flutter clean
    flutter run
    ```
