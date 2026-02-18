# SMTP 配置指南

## 快速配置 SMTP 服务

### Gmail 配置（推荐）

#### 步骤 1：启用两步验证
1. 访问 https://myaccount.google.com/security
2. 找到"两步验证"并开启
3. 按提示完成设置

#### 步骤 2：生成应用专用密码
1. 访问 https://myaccount.google.com/apppasswords
2. 选择"邮件"应用
3. 选择"其他（自定义名称）"设备
4. 输入名称："邮件群发系统"
5. 点击"生成"
6. **复制16位密码**（格式：xxxx xxxx xxxx xxxx）

#### 步骤 3：配置环境变量

创建 `.env.local` 文件：

```bash
cp .env.example .env.local
```

编辑 `.env.local`：

```env
# SMTP 配置
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_SECURE=false
SMTP_USER=你的Gmail邮箱@gmail.com
SMTP_PASS=刚才生成的16位应用密码（去掉空格）
SMTP_FROM_NAME=邮件群发系统
```

### 其他邮箱服务配置

#### QQ 邮箱
1. 登录 QQ 邮箱网页版
2. 设置 -> 账户 -> POP3/IMAP/SMTP/Exchange/CardDAV/CalDAV服务
3. 开启"POP3/SMTP服务"
4. 生成授权码

配置：
```env
SMTP_HOST=smtp.qq.com
SMTP_PORT=587
SMTP_SECURE=false
SMTP_USER=你的QQ号@qq.com
SMTP_PASS=授权码
```

#### 163 邮箱
1. 登录 163 邮箱
2. 设置 -> POP3/SMTP/IMAP
3. 开启"SMTP服务"
4. 设置授权密码

配置：
```env
SMTP_HOST=smtp.163.com
SMTP_PORT=587
SMTP_SECURE=false
SMTP_USER=你的邮箱@163.com
SMTP_PASS=授权密码
```

#### 阿里企业邮箱
```env
SMTP_HOST=smtp.qiye.aliyun.com
SMTP_PORT=587
SMTP_SECURE=false
SMTP_USER=你的企业邮箱@domain.com
SMTP_PASS=邮箱密码
```

#### Outlook/Hotmail
```env
SMTP_HOST=smtp-mail.outlook.com
SMTP_PORT=587
SMTP_SECURE=false
SMTP_USER=你的邮箱@outlook.com
SMTP_PASS=邮箱密码
```

## 验证配置

### 方法 1：使用 API 验证
```bash
curl http://localhost:5000/api/send-email
```

预期响应：
```json
{
  "configured": true,
  "host": "smtp.gmail.com",
  "port": "587",
  "user": "***",
  "message": "SMTP 已配置"
}
```

### 方法 2：发送测试邮件
```bash
curl -X POST http://localhost:5000/api/send-email \
  -H "Content-Type: application/json" \
  -d '{
    "to": "你的测试邮箱@example.com",
    "subject": "测试邮件",
    "content": "这是一封测试邮件"
  }'
```

## 常见问题

### Q: 提示"SMTP 认证失败"
**A:**
- Gmail: 确保使用了应用专用密码，而不是账户密码
- QQ/163: 确保使用了授权码，而不是登录密码
- 检查邮箱地址和密码是否正确

### Q: 提示"无法连接到 SMTP 服务器"
**A:**
- 检查网络连接
- 确认 SMTP 主机和端口是否正确
- 检查防火墙是否阻止了连接
- 某些网络可能需要使用 SSL 端口（465）

### Q: 提示"连接超时"
**A:**
- 检查网络是否稳定
- 尝试更换 SMTP 端口（587 或 465）
- 检查 SMTP_SECURE 设置是否正确（587用false，465用true）

### Q: 邮件发送成功但收件箱没收到
**A:**
- 检查垃圾邮件文件夹
- 等待几分钟（可能有延迟）
- 检查发件箱是否已发送

### Q: Gmail 提示"不够安全的应用"
**A:**
- Gmail 已禁用"不够安全的应用"选项
- **必须**使用应用专用密码
- 按照上面的 Gmail 配置步骤操作

## SMTP 限制说明

### Gmail
- 每日发送限制：500 封
- 单次收件人限制：100 人
- 建议间隔：每封邮件间隔 1-2 秒

### QQ 邮箱
- 每日发送限制：500 封
- 建议间隔：每封邮件间隔 1 秒

### 163 邮箱
- 每日发送限制：200 封
- 建议间隔：每封邮件间隔 2 秒

### 企业邮箱
- 通常限制更高，具体咨询邮箱服务商

## 安全建议

1. **不要提交 `.env.local` 到 Git**
   - 已在 `.gitignore` 中排除
   
2. **定期更换密码**
   - 每 3-6 个月更换一次应用密码
   
3. **监控发送量**
   - 避免触发邮箱服务商的限制
   
4. **使用专用邮箱**
   - 建议使用专门的邮箱用于群发
   - 避免影响个人主邮箱

5. **合规发送**
   - 遵守反垃圾邮件法规
   - 提供退订选项
   - 不要发送违法内容
