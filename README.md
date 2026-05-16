## Prerequisites

Make sure you have the following installed on your system:

- **Docker**: [Installation Guide](https://docs.docker.com/get-docker/)
- **Docker Compose**: [Installation Guide](https://docs.docker.com/compose/install/)

## Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/s-gopi-dev/cron-backup .
```
 

### 2. Build the Containers

```bash
docker compose build
```

### 3. Run the Containers

Once the build is complete, you can start the containers with:

```bash
docker compose up
```

To run the containers in the background (detached mode), use:

```bash
docker compose up -d
```

### 4. Access the Application

- **Web Application**: `http://localhost:80`

### 5. Stopping the Containers

To stop the running containers, use:

```bash
docker compose down
```


### 6. Additional Docker Compose Commands

- **View Logs**: `docker compose logs`
- **Rebuild Containers**: `docker compose up --build`
- **Run a Command in a Running Container**: `docker exec -it <container_name> bash`

## Configuration

If your application requires environment variables or configuration files, you can set them up in the `.env` file or directly within your `docker-compose.yml` file.

## Troubleshooting

### Common Issues

- **Port Conflicts**: Make sure the ports defined in the `docker-compose.yml` file are not being used by other applications.
- **Build Failures**: Ensure that the `Dockerfile` is correctly set up and that all dependencies are properly defined.

### Useful Commands

- **Remove all stopped containers**: `docker container prune`
- **Remove all unused images**: `docker image prune`