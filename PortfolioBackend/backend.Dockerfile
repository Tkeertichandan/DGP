# Stage 1: Build the app
FROM eclipse-temurin:21-jdk AS builder

WORKDIR /mpp

COPY mvnw .          
COPY .mvn/ .mvn
COPY pom.xml ./

COPY src ./src
RUN chmod +x ./mvnw
RUN ./mvnw clean package -DskipTests

# Stage 2: Run the app
FROM eclipse-temurin:21-jdk

WORKDIR /mpp
COPY --from=builder /mpp/target/*.jar app.jar

EXPOSE 1980

ENTRYPOINT ["java", "-jar", "app.jar"]