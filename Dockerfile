# Use OpenJDK 21 as base image
FROM openjdk:21-jdk-slim

# Set working directory
WORKDIR /app

# Copy gradle wrapper, build files, and source code
COPY gradlew build.gradle settings.gradle ./
COPY gradle/ gradle/
COPY src/ src/

# Make gradlew executable
RUN chmod +x gradlew

# Build the application
RUN ./gradlew --no-daemon build

# Expose port 8080 (default Spring Boot port)
EXPOSE 8080

# Run the application
CMD ["java", "-jar", "build/libs/mcp-demo-0.0.1-SNAPSHOT.jar"]
# CMD ["/bin/bash"]
