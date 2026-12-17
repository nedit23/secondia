# Use an official lightweight Java 17 runtime image
FROM eclipse-temurin:17-jre-alpine

# Set the working directory inside the container
WORKDIR /app

# Copy the compiled JAR file from Maven's target folder
# (Make sure the JAR name matches what Maven generates in your target/ folder)
COPY target/*.jar app.jar

# Expose the port your application runs on (change if not 8080)
EXPOSE 8080

# Command to run the application
ENTRYPOINT ["java", "-jar", "app.jar"]
