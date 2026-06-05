FROM node:18-alpine
WORKDIR /app
COPY . .
# 安装系统依赖+项目依赖
RUN apk add --no-cache mongodb redis && npm install
# 生产构建前端资源
RUN npm run build
# 启动脚本：后台启动mongo+redis，再启动codecombat
CMD sh -c "mongod --dbpath /data/db --bind_ip_all & redis-server & npm run proxy"
EXPOSE 3000
# 持久化数据库目录
VOLUME ["/data/db","/data/redis"]
