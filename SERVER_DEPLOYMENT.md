# WTR网站部署指南

## 部署方式

### 方式一：Docker部署（推荐）

#### 1. 准备服务器环境
```bash
# 确保服务器已安装Docker和Docker Compose
docker --version
docker-compose --version
```

#### 2. 上传项目文件
将以下文件上传到服务器：
- `Dockerfile`
- `docker-compose.yml`
- `package.json`
- `pnpm-lock.yaml`
- `next.config.ts`
- `tsconfig.json`
- `postcss.config.mjs`
- `eslint.config.mjs`
- `components.json`
- `public/` 目录
- `src/` 目录
- `.env.production.template`（重命名为`.env.local`并填入配置）

#### 3. 配置环境变量
```bash
# 复制模板
cp .env.production.template .env.local

# 编辑配置文件，填入实际值
nano .env.local
```

必须配置的环境变量：
- `SUPABASE_URL` - Supabase数据库地址
- `SUPABASE_ANON_KEY` - Supabase匿名密钥
- `SMTP_*` - 邮件发送配置（可选）

#### 4. 构建并启动
```bash
# 构建镜像
docker-compose build

# 启动服务
docker-compose up -d

# 查看日志
docker-compose logs -f
```

#### 5. 验证部署
```bash
# 检查容器状态
docker-compose ps

# 测试访问
curl http://localhost:5000
```

---

### 方式二：手动部署

#### 1. 安装Node.js
```bash
# 使用nvm安装Node.js 20
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
source ~/.bashrc
nvm install 20
nvm use 20

# 安装pnpm
npm install -g pnpm
```

#### 2. 上传并安装依赖
```bash
# 上传项目文件到服务器
# 进入项目目录
cd /path/to/project

# 安装依赖
pnpm install

# 配置环境变量
cp .env.production.template .env.local
nano .env.local
```

#### 3. 构建项目
```bash
pnpm run build
```

#### 4. 使用PM2管理进程
```bash
# 安装PM2
npm install -g pm2

# 启动服务
pm2 start pnpm --name "wtr-website" -- start

# 设置开机自启
pm2 startup
pm2 save
```

---

### 方式三：Vercel部署（最简单）

1. 将代码推送到GitHub
2. 登录 [Vercel](https://vercel.com)
3. 导入GitHub仓库
4. 配置环境变量
5. 点击Deploy

---

## 环境变量说明

| 变量名 | 必填 | 说明 |
|--------|------|------|
| `SUPABASE_URL` | ✅ | Supabase项目URL |
| `SUPABASE_ANON_KEY` | ✅ | Supabase匿名密钥 |
| `SMTP_HOST` | ❌ | SMTP服务器地址 |
| `SMTP_PORT` | ❌ | SMTP端口 |
| `SMTP_USER` | ❌ | SMTP用户名 |
| `SMTP_PASS` | ❌ | SMTP密码 |
| `SMTP_FROM` | ❌ | 发件人邮箱 |

---

## 初始化数据

部署完成后，访问以下URL初始化数据：

```
# 初始化产品数据
POST https://your-domain.com/api/admin/init-products

# 初始化网站内容
POST https://your-domain.com/api/admin/init-contents
```

---

## Nginx反向代理配置（可选）

```nginx
server {
    listen 80;
    server_name your-domain.com;

    location / {
        proxy_pass http://127.0.0.1:5000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_cache_bypass $http_upgrade;
    }
}
```

---

## 常见问题

### Q: 构建失败怎么办？
检查Node.js版本是否为20+，确保所有依赖已安装。

### Q: 数据库连接失败？
检查`SUPABASE_URL`和`SUPABASE_ANON_KEY`配置是否正确。

### Q: 邮件发送失败？
检查SMTP配置，确保SMTP服务器允许您的服务器IP访问。
