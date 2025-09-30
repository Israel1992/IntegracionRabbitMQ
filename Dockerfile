# Usar una imagen base de JDK para correr la app
FROM eclipse-temurin:17-jdk-alpine

# Crear directorio en el contenedor
WORKDIR /app

# Copiar el JAR compilado
COPY target/*.jar app.jar

# Puerto que expone Spring Boot (por defecto 8080)
EXPOSE 8081

# Comando para ejecutar la app
ENTRYPOINT ["java", "-jar", "app.jar"]