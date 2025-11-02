# BUILD STAGE
FROM maven:3.9.6-eclipse-temurin-17 AS build
WORKDIR /app

# Önce pom'u kopyalıyoruz (cache için iyi)
COPY pom.xml .
# src klasörünü kopyala
COPY src ./src

# Jar üret
RUN mvn clean package -DskipTests

# RUNTIME STAGE
FROM eclipse-temurin:17-jre-jammy
WORKDIR /app

# Sadece derlenmiş jar'ı al
COPY --from=build /app/target/simple-java-app-1.0.0.jar app.jar

# Çalıştır
ENTRYPOINT ["java", "-jar", "app.jar"]
