# -----------------------------
# Stage 1: Build
# -----------------------------
FROM eclipse-temurin:21-jdk-jammy AS build

# Set working directory
WORKDIR /app

# Copy Maven wrapper and pom files
COPY mvnw pom.xml ./
COPY .mvn .mvn

# Give execute permission to Maven wrapper
RUN chmod +x mvnw

# Download dependencies
RUN ./mvnw dependency:go-offline -B

# Copy source code
COPY src src

# Build the Spring Boot JAR
RUN ./mvnw package -DskipTests

# -----------------------------
# Stage 2: Run
# -----------------------------
FROM eclipse-temurin:21-jdk-jammy

WORKDIR /app

# Copy the JAR from build stage
COPY --from=build /app/target/*.jar app.jar

# Expose port 8080
EXPOSE 8080

# Run the Spring Boot app
ENTRYPOINT ["java", "-jar", "app.jar"]
