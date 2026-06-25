# Paso 1: Compilar la app usando Maven con Java 21
FROM maven:3.9.6-eclipse-temurin-21 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests

# Paso 2: Crear la imagen de ejecución ligera con Java 21
FROM eclipse-temurin:21-jre-jammy
WORKDIR /app
COPY --from=build /app/target/*.jar app.jar

# Buena práctica de seguridad: No correr como usuario root
RUN useradd -m springuser
USER springuser

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]