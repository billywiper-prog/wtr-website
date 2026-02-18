# 邮件自动发送系统

一个基于 Next.js 开发的现代化邮件自动发送系统，具有简洁美观的用户界面和强大的后端支持。

## 功能特性

✨ **核心功能**
- 📧 支持单封邮件发送
- 📝 富文本邮件内容编辑
- 👥 支持抄送（CC）和密送（BCC）
- 📊 发送历史记录
- 🔒 SMTP 安全认证
- 🎨 美观的渐变 UI 设计

🚀 **技术特性**
- Next.js 16 (App Router)
- React 19
- TypeScript
- shadcn/ui 组件库
- Tailwind CSS
- Nodemailer 邮件发送

## 快速开始

### 1. 配置 SMTP

复制环境变量示例文件：

\`\`\`bash
cp .env.example .env.local
\`\`\`

编辑 `.env.local` 文件，填写您的 SMTP 配置：

\`\`\`env
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=your-email@gmail.com
SMTP_PASS=your-app-password
\`\`\`

### 2. 安装依赖

\`\`\`bash
pnpm install
\`\`\`

### 3. 启动开发服务器

\`\`\`bash
pnpm dev
\`\`\`

访问 http://localhost:5000 开始使用。

## SMTP 配置指南

### Gmail 配置

1. 登录您的 Google 账户
2. 开启两步验证：https://myaccount.google.com/security
3. 生成应用专用密码：https://myaccount.google.com/apppasswords
4. 选择"邮件"和"其他（自定义名称）"
5. 点击"生成"获取16位密码
6. 将生成的密码填入 `SMTP_PASS`

### 其他邮箱服务

| 邮箱服务 | SMTP 服务器 | 端口 | 加密 |
|---------|------------|------|------|
| Gmail | smtp.gmail.com | 587 | TLS |
| Outlook | smtp-mail.outlook.com | 587 | TLS |
| QQ邮箱 | smtp.qq.com | 587 | TLS |
| 163邮箱 | smtp.163.com | 587 | TLS |
| 阿里企业邮箱 | smtp.qiye.aliyun.com | 587 | TLS |

## 使用说明

1. **填写收件人邮箱**：在"收件人"输入框中输入目标邮箱地址
2. **添加抄送/密送**（可选）：在对应输入框中填写
3. **输入主题**：填写邮件主题
4. **编写内容**：在内容区域输入邮件正文
5. **发送邮件**：点击"发送邮件"按钮
6. **查看历史**：右侧面板显示最近的发送记录

## 演示模式

如果未配置 SMTP，系统将运行在演示模式下，邮件不会被真实发送，但可以体验完整的用户界面流程。

## API 接口

### 发送邮件

\`\`\`
POST /api/send-email
\`\`\`

请求体：
\`\`\`json
{
  "to": "recipient@example.com",
  "subject": "邮件主题",
  "content": "邮件内容",
  "cc": "cc@example.com",
  "bcc": "bcc@example.com"
}
\`\`\`

响应：
\`\`\`json
{
  "success": true,
  "message": "邮件发送成功",
  "details": {
    "messageId": "<message-id>",
    "to": "recipient@example.com",
    "subject": "邮件主题"
  }
}
\`\`\`

### 检查 SMTP 配置

\`\`\`
GET /api/send-email
\`\`\`

响应：
\`\`\`json
{
  "configured": true,
  "host": "smtp.gmail.com",
  "port": "587",
  "user": "***",
  "message": "SMTP 已配置"
}
\`\`\`

## 技术栈

- **前端框架**: Next.js 16 (App Router)
- **UI 库**: React 19
- **语言**: TypeScript 5
- **组件库**: shadcn/ui (基于 Radix UI)
- **样式**: Tailwind CSS 4
- **邮件发送**: Nodemailer
- **包管理**: pnpm

## 开发

\`\`\`bash
# 安装依赖
pnpm install

# 启动开发服务器
pnpm dev

# 构建生产版本
pnpm build

# 启动生产服务器
pnpm start

# 类型检查
pnpm ts-check
\`\`\`

## 许可证

MIT
