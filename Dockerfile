# ETAPA 1: Compilación (Docker descarga Maven y compila por ti)
FROM maven:3.9.6-eclipse-temurin-21-alpine AS build
WORKDIR /app
COPY . .
# Esto compila el proyecto aunque no tengas Maven en el PC
RUN mvn clean package -DskipTests

# ETAPA 2: Ejecución (Crea la imagen final liviana)
FROM eclipse-temurin:21-jdk-alpine
WORKDIR /app
COPY --from=build /app/target/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]