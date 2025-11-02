# Docker Multi-Stage Build Demo

This project demonstrates a simple Java application using Docker multi-stage builds.

## Running with Docker

### 1. Build the Image
```bash
docker build -t simple-java-app .
```

### 2. Run the Container
```bash
docker run --rm simple-java-app
```

You should see the output:
```
Hello from Docker multi-stage build 👋
```

## Development Tools

### Inspecting the Container
To explore the container's filesystem:

1. Start an interactive shell:
```bash
docker run -it --entrypoint sh simple-java-app
```

2. Inside the container, you can:
   - List application files:
     ```bash
     ls -l /app
     ```
   - Run the application manually:
     ```bash
     java -jar app.jar
     ```

### Image Details
- The image is built using multi-stage builds to minimize size
- Final image contains only the necessary runtime components
- Application JAR is located at `/app/app.jar`