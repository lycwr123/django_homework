
# Django 项目 Docker 部署

Python 开发部署实训作业。

## 技术栈

- Python 3.10
- Django 4.2.11
- Gunicorn
- Docker

## 项目结构

```text
django_homework/
├── app/
├── mysite/
├── manage.py
├── requirements.txt
├── Dockerfile
├── .dockerignore
├── .gitignore
├── deploy.sh
└── README.md
```

## 环境准备

需要安装：

- Python 3.10+
- Git
- Docker

## 配置环境变量

在项目根目录创建 `.env` 文件：

```text
DJANGO_SECRET_KEY=请自行生成并填写
```

不要将 `.env` 上传到 GitHub。

## Django 本地运行

安装依赖：

```bash
pip install -r requirements.txt
```

启动：

```bash
python manage.py runserver 0.0.0.0:8000
```

## Docker 部署

构建镜像：

```bash
docker build -t django-demo .
```

启动容器：

```bash
docker run -d \
  --env-file .env \
  -p 8000:8000 \
  --name django-demo \
  django-demo
```

## 自动化部署

```bash
chmod +x deploy.sh
./deploy.sh
```

脚本将执行：

1. 拉取 GitHub 最新代码
2. 构建 Docker 镜像
3. 停止并删除旧容器
4. 启动新容器

## 访问项目

浏览器访问：

http://127.0.0.1:8000/

预期页面：

Python开发部署实训作业

## 常用命令

```bash
docker ps
docker logs django-demo
docker rm -f django-demo
```
