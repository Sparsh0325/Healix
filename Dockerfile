FROM maven:3.10.2-eclipse-temurin-17 AS build

WORKDIR /build
COPY pom.xml .
COPY src ./src
RUN mvn --batch-mode --no-transfer-progress package -DskipTests

FROM tomcat:11.0.29-jdk17-temurin-noble

ENV CATALINA_OPTS="-XX:InitialRAMPercentage=10.0 -XX:MaxRAMPercentage=60.0"

RUN rm -rf /usr/local/tomcat/webapps/*
COPY --from=build /build/target/Healix-1.0-SNAPSHOT.war /usr/local/tomcat/webapps/ROOT.war
COPY docker-entrypoint.sh /usr/local/bin/healix-entrypoint.sh
RUN chmod +x /usr/local/bin/healix-entrypoint.sh

EXPOSE 10000
ENTRYPOINT ["/usr/local/bin/healix-entrypoint.sh"]
