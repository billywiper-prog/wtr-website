# 邮件群发系统 - 部署指南

## 系统状态

✅ **已部署完成**
- 服务运行在：http://localhost:5000
- 类型检查：通过
- API 测试：通过
- 页面访问：正常

## 立即使用

### 方式一：演示模式（当前已启用）

**无需任何配置，直接使用：**

1. 访问 http://localhost:5000
2. 切换到"收件人"标签
3. 添加收件人（手动添加或批量导入）
4. 切换到"撰写邮件"标签
5. 填写主题和内容
6. 点击"发送给 X 位收件人"

**演示模式说明：**
- 邮件不会真实发送
- 适合测试功能和体验界面
- 发送记录会在"发送进度"中显示

### 方式二：启用真实邮件发送

**步骤 1：配置 SMTP**

创建 `.env.local` 文件：

```bash
# 在项目根目录执行
cat > /workspace/projects/.env.local << 'EOF'
# SMTP 配置 - Gmail 示例
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_SECURE=false
SMTP_USER=你的Gmail@gmail.com
SMTP_PASS=你的应用专用密码
SMTP_FROM_NAME=邮件群发系统
EOF
```

**Gmail 用户获取应用密码：**
1. 访问：https://myaccount.google.com/apppasswords
2. 选择"邮件" -> "其他（自定义名称）"
3. 输入名称："邮件群发系统"
4. 点击"生成"，复制16位密码
5. 粘贴到 SMTP_PASS

**步骤 2：验证配置**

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

**步骤 3：测试发送**

```bash
curl -X POST http://localhost:5000/api/send-email \
  -H "Content-Type: application/json" \
  -d '{
    "to": "你的测试邮箱@example.com",
    "subject": "测试邮件",
    "content": "这是一封测试邮件"
  }'
```

检查收件箱是否收到邮件。

## 功能清单

### ✅ 已实现功能

#### 收件人管理
- [x] 手动添加收件人
- [x] 批量导入（CSV）
- [x] 收件人列表管理
- [x] 单个删除
- [x] 清空列表
- [x] 支持姓名、公司字段

#### 邮件编辑
- [x] 邮件主题编辑
- [x] 邮件内容编辑
- [x] 模板变量支持（{email}, {name}, {company}）
- [x] 预设模板选择
- [x] 保存为模板

#### 批量发送
- [x] 单封邮件发送
- [x] 批量邮件发送
- [x] 并发控制
- [x] 暂停/继续发送
- [x] 发送间隔控制

#### 进度跟踪
- [x] 实时进度显示
- [x] 发送统计（总计、成功、失败）
- [x] 当前发送邮箱显示
- [x] 发送记录列表
- [x] 结果导出（CSV）

#### 用户体验
- [x] 响应式设计
- [x] 暗色模式支持
- [x] 美观的渐变UI
- [x] 友好的错误提示
- [x] 标签页导航

#### 邮件功能
- [x] HTML 邮件格式
- [x] 自动美化邮件样式
- [x] 演示模式支持
- [x] SMTP 认证
- [x] 错误处理

## API 接口文档

### 1. 检查 SMTP 配置

```http
GET /api/send-email
```

**响应示例：**
```json
{
  "configured": false,
  "host": "smtp.gmail.com",
  "port": "587",
  "message": "SMTP 未配置，当前为演示模式"
}
```

### 2. 发送单封邮件

```http
POST /api/send-email
Content-Type: application/json

{
  "to": "user@example.com",
  "subject": "邮件主题",
  "content": "邮件内容",
  "cc": "cc@example.com",
  "bcc": "bcc@example.com"
}
```

**响应示例：**
```json
{
  "success": true,
  "message": "邮件发送成功",
  "details": {
    "to": "user@example.com",
    "subject": "邮件主题",
    "mode": "demo"
  }
}
```

### 3. 批量发送邮件

```http
POST /api/bulk-send
Content-Type: application/json

{
  "recipients": [
    {"email": "user1@example.com", "name": "张三", "company": "ABC"},
    {"email": "user2@example.com", "name": "李四", "company": "XYZ"}
  ],
  "subject": "邮件主题 - {company}",
  "content": "尊敬的{name}，\n\n您好！",
  "concurrency": 5
}
```

**响应示例：**
```json
{
  "success": true,
  "message": "批量发送完成：成功 2 封，失败 0 封",
  "summary": {
    "total": 2,
    "success": 2,
    "failed": 0
  },
  "results": [...]
}
```

## 测试报告

### ✅ 类型检查
```
> pnpm ts-check
无错误
```

### ✅ 页面访问
```
HTTP/1.1 200 OK
Content-Type: text/html
```

### ✅ 单邮件 API
```
POST /api/send-email
响应：成功（演示模式）
```

### ✅ 批量发送 API
```
POST /api/bulk-send
测试：2 封邮件
结果：成功 2 封，失败 0 封
```

### ✅ 日志检查
```
无错误日志
```

## 配置文件

### 环境变量模板
文件：`.env.example`

### 实际配置
文件：`.env.local`（需创建）

### 配置指南
文件：`SMTP_SETUP.md`

### 完整文档
文件：`README_BULK_EMAIL.md`

## 技术栈

- **前端框架**：Next.js 16 (App Router)
- **UI 库**：React 19
- **语言**：TypeScript 5
- **组件库**：shadcn/ui
- **样式**：Tailwind CSS 4
- **邮件发送**：Nodemailer
- **包管理**：pnpm

## 下一步

### 推荐操作

1. **体验演示模式**
   - 直接使用，无需配置
   - 熟悉界面和功能

2. **配置真实 SMTP**
   - 参考 `SMTP_SETUP.md`
   - Gmail 配置最简单（推荐）

3. **测试发送**
   - 先发少量测试邮件
   - 检查收件箱和垃圾箱

4. **正式使用**
   - 准备收件人列表
   - 设计邮件模板
   - 分批发送，避免限制

### 可选扩展

1. **数据持久化**
   - 集成数据库（Supabase）
   - 保存收件人列表和发送记录

2. **高级功能**
   - 附件支持
   - 定时发送
   - A/B 测试
   - 邮件追踪

3. **UI 增强**
   - 富文本编辑器
   - 邮件预览
   - 更多模板

## 支持

- **配置问题**：查看 `SMTP_SETUP.md`
- **使用问题**：查看 `README_BULK_EMAIL.md`
- **技术问题**：检查浏览器控制台和服务器日志

## 许可证

MIT

---

**系统已就绪，祝使用愉快！**
