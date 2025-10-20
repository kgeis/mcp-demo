# MCP Demo Application

A Spring Boot application demonstrating Spring AI MCP (Model Context Protocol) server with a simple "hello world" tool.

## Prerequisites

### For Gradle (Development)
- Java 21

### For Docker
- Docker

## Running the Application

### Option 1: Using Gradle (Recommended for Development)

1. Navigate to the project directory:
   ```bash
   cd mcp-demo
   ```

2. Run the application using Gradle:
   ```bash
   ./gradlew bootRun
   ```

   Or on Windows:
   ```bash
   gradlew.bat bootRun
   ```

3. The application will start on `http://localhost:8080`

### Option 2: Using Docker

1. Build the Docker image:
   ```bash
   docker build -t mcp-demo .
   ```

2. Run the container:
   ```bash
   docker run -p 8080:8080 mcp-demo
   ```

3. The application will be available on `http://localhost:8080`

## MCP Tool

The application exposes a "hello_world" MCP tool that:
- Takes an optional `name` parameter
- Returns a personalized greeting message
- Can be accessed by MCP clients

## Building the Application

To build the application without running it:
```bash
./gradlew build
```

The JAR file will be created in `build/libs/mcp-demo-0.0.1-SNAPSHOT.jar`
