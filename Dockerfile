# 1. 基础镜像：使用官方 Python 3.9 版本 (和你本地开发环境保持一致)
FROM python:3.9

# 2. 设置工作目录：容器内部的 /app 目录
WORKDIR /app

# 3. 环境变量：防止Python生成.pyc缓存文件，让日志实时输出
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# 4. 安装依赖：先复制依赖文件，再安装
# (这样做的好处是：如果代码变了但依赖没变，Docker可以利用缓存加速构建)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 5. 复制代码：将整个项目代码复制到容器的 /app 目录
COPY . .

# 6. 暴露端口：告诉外界这个容器监听 8000 端口
EXPOSE 8000

# 7. 启动命令：容器启动时自动执行的命令
# 注意：0.0.0.0 表示允许外部访问，不仅仅是localhost
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]	
