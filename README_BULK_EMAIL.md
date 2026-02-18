# 邮件群发系统 - 完整使用指南

## 系统概述

这是一个功能完整的邮件群发系统，支持：
- ✅ 收件人批量导入（CSV、手动添加）
- ✅ 邮件模板管理
- ✅ 变量替换（{email}, {name}, {company}）
- ✅ 实时发送进度跟踪
- ✅ 发送结果统计与导出
- ✅ 并发控制
- ✅ 暂停/继续发送
- ✅ SMTP 配置支持

## 快速开始

### 1. 访问系统
```
http://localhost:5000
```

### 2. 配置 SMTP（如需真实发送）
参见 `SMTP_SETUP.md` 文件，或按照以下步骤：

**Gmail 配置（最简单）：**
1. 访问 https://myaccount.google.com/apppasswords
2. 生成应用专用密码
3. 创建 `.env.local` 文件：
   ```env
   SMTP_HOST=smtp.gmail.com
   SMTP_PORT=587
   SMTP_SECURE=false
   SMTP_USER=你的Gmail@gmail.com
   SMTP_PASS=应用专用密码
   ```

### 3. 开始使用

#### 方式一：演示模式（无需配置）
- 直接使用系统，邮件会模拟发送
- 适合测试和体验功能

#### 方式二：真实发送
- 配置 SMTP 后，所有邮件将真实发送

## 功能详解

### 📧 撰写邮件

#### 邮件变量
支持以下变量，发送时会自动替换：
- `{email}` - 收件人邮箱
- `{name}` - 收件人姓名
- `{company}` - 收件人公司

**示例：**
```
主题：产品更新通知 - {company}

内容：
尊敬的 {name}，

您好！{company} 的新产品已上线...

此致
团队
```

#### 使用模板
1. 点击"选择模板"下拉框
2. 选择预设模板，自动填充主题和内容
3. 或点击"保存为模板"保存当前邮件

### 👥 收件人管理

#### 手动添加
1. 切换到"收件人"标签
2. 填写邮箱、姓名（可选）、公司（可选）
3. 点击"添加收件人"

#### 批量导入
1. 点击"批量导入"按钮
2. 选择 CSV 文件或直接粘贴数据

**CSV 格式：**
```csv
email,name,company
user1@example.com,张三,ABC公司
user2@example.com,李四,XYZ公司
user3@example.com,王五,
```

#### 管理收件人
- 查看收件人列表
- 单个删除
- 清空列表

### 📊 发送进度

#### 实时监控
- 总计邮件数
- 已发送数
- 成功/失败统计
- 当前进度条
- 正在发送的邮箱地址

#### 控制操作
- **暂停发送**：暂停当前发送任务
- **继续发送**：恢复暂停的任务
- **重置**：清除发送记录
- **导出结果**：下载 CSV 格式的发送报告

#### 发送记录
- 显示每封邮件的发送结果
- 成功/失败状态
- 时间戳
- 错误消息（如果失败）

## API 接口

### 单封邮件发送
```bash
POST /api/send-email

{
  "to": "user@example.com",
  "subject": "邮件主题",
  "content": "邮件内容"
}
```

### 批量发送
```bash
POST /api/bulk-send

{
  "recipients": [
    {"email": "user1@example.com", "name": "张三", "company": "ABC"},
    {"email": "user2@example.com", "name": "李四", "company": "XYZ"}
  ],
  "subject": "邮件主题",
  "content": "邮件内容",
  "concurrency": 5
}
```

### 检查 SMTP 配置
```bash
GET /api/send-email
```

## 最佳实践

### 发送策略
1. **分批发送**：大量邮件建议分批发送，避免触发限制
2. **合理间隔**：每封邮件间隔 1-2 秒
3. **避开高峰**：避免在邮件高峰期发送

### 内容建议
1. **个性化**：使用变量让邮件更个性化
2. **清晰主题**：主题简洁明了
3. **避免垃圾词汇**：如"免费"、"促销"等
4. **提供退订**：合法合规

### 发送量建议
- Gmail: 每日不超过 500 封
- QQ 邮箱: 每日不超过 500 封
- 163 邮箱: 每日不超过 200 封

## 故障排查

### 邮件发送失败
1. 检查 SMTP 配置是否正确
2. 查看错误消息判断原因
3. 参考 SMTP_SETUP.md 中的常见问题

### 页面无响应
1. 检查浏览器控制台错误
2. 确认后端服务正常运行
3. 查看服务器日志

### 性能问题
1. 减少并发数
2. 分批发送
3. 检查网络连接

## 技术架构

### 前端
- **框架**: Next.js 16 (App Router)
- **UI**: React 19 + shadcn/ui
- **样式**: Tailwind CSS
- **状态管理**: React Hooks

### 后端
- **运行时**: Node.js
- **邮件库**: Nodemailer
- **API**: Next.js API Routes

### 特性
- 响应式设计
- 暗色模式支持
- 实时进度更新
- 并发控制
- 错误处理

## 开发命令

```bash
# 安装依赖
pnpm install

# 开发模式
pnpm dev

# 构建生产版本
pnpm build

# 启动生产服务
pnpm start

# 类型检查
pnpm ts-check
```

## 文件结构

```
/workspace/projects/
├── src/
│   ├── app/
│   │   ├── page.tsx              # 主页面
│   │   ├── api/
│   │   │   ├── send-email/       # 单邮件API
│   │   │   └── bulk-send/        # 批量发送API
│   │   └── ...
│   └── components/ui/            # UI组件
├── .env.example                  # 环境变量模板
├── .env.local                    # 实际配置（不提交）
├── SMTP_SETUP.md                 # SMTP配置指南
└── README_BULK_EMAIL.md          # 本文档
```

## 安全提醒

⚠️ **重要安全提示**

1. **不要提交 `.env.local` 到版本控制**
2. **定期更换 SMTP 密码**
3. **使用专用邮箱进行群发**
4. **遵守反垃圾邮件法规**
5. **不要发送违法或欺诈内容**

## 许可证

MIT

## 支持

如遇问题，请查看：
1. SMTP_SETUP.md - SMTP 配置指南
2. 浏览器控制台 - 前端错误
3. 服务器日志 - 后端错误
