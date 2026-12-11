
FROM eclipse-temurin:21-jdk

WORKDIR /app

COPY . .

RUN mkdir -p web lib \
    && cp style.css web/style.css \
    && cp mysql-connector-j-26.10.0.jar lib/ \
    && javac -cp lib/mysql-connector-j-26.10.0.jar Main.java

EXPOSE 8080

CMD ["java", "-cp", ".:lib/mysql-connector-j-26.10.0.jar", "Main"]
