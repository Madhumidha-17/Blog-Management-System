# Stage 1: Build the Maven application
FROM maven:3.9.6-eclipse-temurin-17 AS builder
WORKDIR /app
COPY pom.xml .
COPY src ./src

# Build the WAR package
RUN mvn clean package -DskipTests

# Stage 2: Package the built WAR in Apache Tomcat 10
FROM tomcat:10.1-jdk17-temurin
WORKDIR /usr/local/tomcat

# Remove default Tomcat webapps to avoid conflicts
RUN rm -rf webapps/ROOT webapps/docs webapps/examples

# Copy our WAR file as the ROOT application
COPY --from=builder /app/target/blog-management-system.war webapps/ROOT.war

EXPOSE 8080
CMD ["catalina.sh", "run"]
