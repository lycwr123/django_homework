
#!/bin/bash
set -e

IMAGE_NAME="django-demo"
CONTAINER_NAME="django-demo"
HOST_PORT=8000
CONTAINER_PORT=8000

echo "==> 检查环境变量文件..."

if [ ! -f .env ]; then
    echo "错误：没有找到 .env 文件！"
    exit 1
fi

if ! grep -q '^DJANGO_SECRET_KEY=.' .env; then
    echo "错误：.env 中没有配置 DJANGO_SECRET_KEY！"
    exit 1
fi

echo "==> 1. 拉取 GitHub 最新代码..."
git pull --ff-only origin main

echo "==> 2. 构建 Docker 镜像..."
docker build -t "$IMAGE_NAME" .

echo "==> 3. 停止并删除旧容器..."
docker rm -f "$CONTAINER_NAME" 2>/dev/null || true

echo "==> 4. 启动新容器..."
docker run -d \
  --env-file .env \
  -p "$HOST_PORT:$CONTAINER_PORT" \
  --name "$CONTAINER_NAME" \
  "$IMAGE_NAME"

echo "==> 检查容器状态..."
sleep 2
docker ps --filter "name=$CONTAINER_NAME"

echo "==> 检查服务响应..."
curl --fail http://127.0.0.1:$HOST_PORT/

echo ""
echo "部署完成！访问：http://127.0.0.1:$HOST_PORT"
