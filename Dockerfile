# Use Red Hat UBI with OpenJDK 21 as the base image
FROM registry.access.redhat.com/ubi9/openjdk-21:latest

# Set the working directory inside the container
WORKDIR /app

# Copy the application JAR file into the container
COPY target/*.jar checklist.jar

# Expose the port your Spring Boot app runs on (default 8080)
EXPOSE 8080

# Run the application
ENTRYPOINT ["java", "-jar", "checklist.jar"]