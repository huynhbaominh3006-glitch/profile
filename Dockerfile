# =========================
# Stage 1: Build bằng Maven
# =========================
FROM maven:3.9.6-eclipse-temurin-17 AS builder

# Tạo thư mục làm việc
WORKDIR /app

# Copy pom.xml và source code
COPY pom.xml .
COPY src ./src

# Build WAR file (bỏ qua test cho nhanh)
RUN mvn clean package -DskipTests

# =========================
# Stage 2: Run bằng Tomcat
# =========================
FROM tomcat:10.1-jdk17

# Xóa ứng dụng mặc định của Tomcat
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy WAR build ở stage 1 sang Tomcat
COPY --from=builder /app/target/*.war /usr/local/tomcat/webapps/ROOT.war

# Mở port 8080
EXPOSE 8080

# Chạy Tomcat
CMD ["catalina.sh", "run"]
