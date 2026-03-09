#!/bin/bash


# 配置区域
# 这些变量对应你 docker-compose.yml 里的设置
DB_CONTAINER_NAME="my_mysql_db"  # 容器名称 (注意：这里用容器名更稳妥，或者用服务名 'db')
DB_USER="myuser"
DB_PASSWORD="mypassword"
DB_NAME="mydb"

# 备份存放目录
BACKUP_DIR="./backups"

# 生成带时间戳的文件名
# 格式例如：mydb_2026-03-06_15-30-00.sql
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
FILE_NAME="${DB_NAME}_${TIMESTAMP}.sql"

# ================= 逻辑区域 =================

echo "🚀 开始备份数据库: ${DB_NAME} ..."

# 1. 确保备份目录存在
if [ ! -d "$BACKUP_DIR" ]; then
    echo "📂 创建备份目录: $BACKUP_DIR"
    mkdir -p "$BACKUP_DIR"
fi

# 2. 执行备份命令
# 注意：这里使用 docker exec (而不是 compose exec) 以便在脚本中更灵活地控制输出路径
# 如果是在 docker-compose 环境下，推荐使用 docker-compose exec
docker-compose exec -T db mysqldump -u${DB_USER} -p${DB_PASSWORD} ${DB_NAME} > "${BACKUP_DIR}/${FILE_NAME}"

# 检查上一条命令是否成功 ($? 代表上一个命令的退出状态码，0表示成功)
if [ $? -eq 0 ]; then
    echo "✅ 备份成功！文件已保存至: ${BACKUP_DIR}/${FILE_NAME}"
    # 可选：列出文件大小
    ls -lh "${BACKUP_DIR}/${FILE_NAME}"
else
    echo "❌ 备份失败！请检查数据库容器是否运行或密码是否正确。"
    exit 1
fi

# 3. (进阶) 清理旧备份，只保留最近 7 天的
# 防止硬盘被撑爆
echo "🧹 正在清理 7 天前的旧备份..."
find "$BACKUP_DIR" -name "*.sql" -type f -mtime +7 -delete
echo "✨ 清理完成。"
