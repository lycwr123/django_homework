# Django 项目 Docker 部署

Python 开发部署实训作业。

## 技术栈

-   Python 3.10
-   Django 4.2.11
-   Gunicorn
-   Docker

## 项目结构

``` text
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

-   Python 3.10+
-   Git
-   Docker

## 配置环境变量

在项目根目录创建 `.env` 文件：

``` text
DJANGO_SECRET_KEY=请自行生成并填写
```

不要将 `.env` 上传到 GitHub。请使用自己生成的随机密钥替换示例文字。

可以使用以下命令生成密钥：

``` bash
python -c "import secrets; print(secrets.token_urlsafe(50))"
```

## Django 本地运行

安装依赖：

``` bash
pip install -r requirements.txt
```

启动：

``` bash
python manage.py runserver 0.0.0.0:8000
```

## Docker 部署

构建镜像：

``` bash
docker build -t django-demo .
```

启动容器：

``` bash
docker run -d \
  --env-file .env \
  -p 8000:8000 \
  --name django-demo \
  django-demo
```

## 自动化部署

``` bash
chmod +x deploy.sh
./deploy.sh
```

脚本将执行：

1.  检查 `.env` 文件及密钥配置
2.  拉取 GitHub 最新代码
3.  构建 Docker 镜像
4.  停止并删除旧容器
5.  启动新容器
6.  检查容器状态及网页响应

**注意：** 运行自动部署脚本前，请使用 Git Clone
获取项目源码，不要直接使用 GitHub Download ZIP。因为脚本需要通过
`git pull` 拉取远程仓库的最新代码。GitHub Download ZIP
可用于查看或提交源码，但解压后的目录不包含 Git
仓库信息，不能直接执行脚本中的 `git pull`。

克隆项目的命令：

``` bash
git clone https://github.com/lycwr123/django_homework.git
cd django_homework
```

克隆后，请在项目根目录创建 `.env` 文件并填写自己的
`DJANGO_SECRET_KEY`，再运行自动部署脚本。

## 访问项目

浏览器访问：

``` text
http://127.0.0.1:8000/
```

预期页面：

``` text
Python 开发部署实训作业
```

## 常用命令

``` bash
docker ps
docker logs django-demo
docker rm -f django-demo
```
