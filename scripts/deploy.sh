#!/bin/bash
# Build and deploy portfolio website using Docker

PROJECT_DIR="$HOME/linux-fundamentals-project"
IMAGE_NAME="mysite:1.0"
CONTAINER_NAME="mysite-container"

if [ ! -d "$PROJECT_DIR/site" ] || [ ! -f "$PROJECT_DIR/Dockerfile" ]; then
    echo "Error: Project files missing" >&2
    exit 1
fi

cd "$PROJECT_DIR" || exit 1

echo "Building Docker image..."
if ! docker build -t "$IMAGE_NAME" .; then
    echo "Error: Docker build failed" >&2
    exit 1
fi

echo "Stopping old container..."
docker rm -f "$CONTAINER_NAME" 2>/dev/null || true

echo "Starting website container..."
if ! docker run -d --name "$CONTAINER_NAME" --restart unless-stopped -p 80:80 "$IMAGE_NAME"; then
    echo "Error: Container deployment failed" >&2
    exit 1
fi

echo "Deployment successful!"
exit 0
