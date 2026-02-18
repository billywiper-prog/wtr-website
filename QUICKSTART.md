# 快速开始指南

## 立即使用（演示模式）

系统当前运行在演示模式下，无需配置即可体验完整界面：

1. 访问 http://localhost:5000
2. 填写邮件信息
3. 点击发送 - 系统会模拟发送过程

⚠️ 注意：演示模式下邮件不会真实发送

## 启用真实邮件发送

### 步骤 1：准备 SMTP 服务

**使用 Gmail（推荐）：**
1. 访问 https://myaccount.google.com/security
2. 开启"两步验证"
3. 访问 https://myaccount.google.com/apppasswords
4. 生成应用专用密码（选择"邮件" -> "其他"）
5. 复制生成的16位密码

### 步骤 2：配置环境变量

创建 `.env.local` 文件：

\`\`\`bash
cp .env.example .env.local
\`\`\`

编辑 `.env.local`，填写配置：

\`\`\`env
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_SECURE=false
SMTP_USER=你的Gmail邮箱@gmail.com
SMTP_PASS=刚才生成的应用专用密码
SMTP_FROM_NAME=邮件自动发送系统
\`\`\`

### 步骤 3：重启服务

\`\`\`bash
# 停止当前服务（如果需要）
# pkill -f "next-server"

# 或者直接修改 .env.local 后，Next.js 会自动重载
\`\`\`

### 步骤 4：验证配置

访问 http://localhost:5000/api/send-email

应该看到：
\`\`\`json
{
  "configured": true,
  "host": "smtp.gmail.com",
  "port": "587",
  "user": "***",
  "message": "SMTP 已配置"
}
\`\`\`

## 常见问题

**Q: 为什么邮件发送失败？**
A: 检查以下几点：
- SMTP 用户名和密码是否正确
- Gmail 用户是否开启了应用专用密码
- 网络是否能访问 SMTP 服务器

**Q: 如何使用 QQ/163 邮箱？**
A: 
- QQ邮箱：需要到邮箱设置中开启 SMTP 服务并获取授权码
- 163邮箱：同样需要在设置中开启 SMTP 并使用授权码

**Q: 支持发送附件吗？**
A: 当前版本暂不支持附件，后续版本会添加此功能

## 技术支持

查看完整文档：README_EMAIL.md
