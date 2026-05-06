# n8n 中文汉化版 v1.87.2

**n8n v1.87.2 完整中文汉化 Docker 镜像**，开箱即用，无需修改配置。

> **English summary below** — see [English README](#english)

---

## 汉化内容

| 类别 | 数量 | 说明 |
|------|------|------|
| UI 界面 | 3,036 个翻译键 | 登录、侧边栏、工作流编辑器、节点面板等全部界面 |
| 核心节点 | 25 个节点 | Code、If、Set、Merge、Switch、Webhook、HTTP 请求等 |
| AI / LangChain 节点 | 13 个节点 | AI 智能体、OpenAI 聊天模型、LLM 链、工具节点等 |
| 凭据 | 14 个凭据类型 | SMTP、GitHub、Slack、Google Sheets、PostgreSQL 等 |

---

## 效果预览

- **登录页**：邮箱 / 密码 / 忘记密码，全中文
- **工作流列表**：工作流 / 凭据 / 执行记录
- **节点选择面板**：什么触发此工作流？/ 手动触发 / 按计划 / …
- **编辑器工具栏**：测试工作流 / 测试步骤 / 停用 / 删除

---

## 快速使用

### 方式一：docker compose（推荐）

```bash
# 1. 克隆本仓库
git clone https://github.com/szgody/n8n-mcp_cn.git
cd n8n-mcp_cn

# 2. 构建并启动
docker compose up -d --build

# 3. 打开浏览器
open http://localhost:5678
```

首次启动会自动构建镜像（约 2–3 分钟），之后重启速度正常。

### 方式二：docker run

```bash
# 先构建镜像
git clone https://github.com/szgody/n8n-mcp_cn.git
cd n8n-mcp_cn
docker build -t n8n-zh:1.87.2 .

# 运行容器
docker run -d \
  --name n8n-zh \
  --restart unless-stopped \
  -p 5678:5678 \
  -e N8N_DEFAULT_LOCALE=zh-CN \
  -e N8N_SECURE_COOKIE=false \
  -v n8n_data:/home/node/.n8n \
  n8n-zh:1.87.2
```

---

## 目录结构

```
n8n-mcp_cn/
├── Dockerfile                # Docker 镜像定义
├── docker-compose.yml        # 一键部署配置
├── patches/
│   ├── node-types.js         # 修复翻译路径加载逻辑
│   └── index-D76xStxp.js    # 已打补丁的前端 Bundle
├── locales/
│   └── zh-CN.json            # UI 全局翻译（3,036 键）
├── nodes/                    # 节点翻译（25 个）
│   ├── Code/translations/zh-CN/code.json
│   ├── If/v2/translations/zh-CN/if.json
│   ├── HttpRequest/v3/translations/zh-CN/httpRequest.json
│   └── ...
├── langchain/                # LangChain 节点翻译（13 个）
│   ├── agents/Agent/translations/zh-CN/agent.json
│   ├── llms/LMChatOpenAi/translations/zh-CN/lmChatOpenAi.json
│   └── ...
└── credentials/              # 凭据翻译（14 个）
    ├── smtp.json
    ├── githubApi.json
    └── ...
```

---

## 已翻译节点列表

<details>
<summary>核心节点（点击展开）</summary>

| 节点 | 中文名 |
|------|--------|
| Code | 代码 |
| If / v2 | 条件判断 |
| Set / v2 | 编辑字段 |
| Merge / v3 | 合并 |
| Switch / v3 | 条件分支 |
| Webhook | Webhook 触发器 |
| Schedule Trigger | 定时触发器 |
| HTTP Request / v3 | HTTP 请求 |
| Filter / v2 | 过滤器 |
| Wait | 等待 |
| Respond to Webhook | 响应 Webhook |
| Sticky Note | 便签 |
| Split In Batches / v3 | 批量处理 |
| Execute Workflow | 执行工作流 |
| Email Send / v2 | 发送邮件 |
| Email Read IMAP / v2 | 读取邮件 IMAP |
| GitHub | GitHub |
| Google Sheets / v2 | Google 表格 |
| Airtable / v2 | Airtable |
| Notion / v2 | Notion |
| PostgreSQL / v2 | PostgreSQL |
| MySQL / v2 | MySQL |
| Slack / v2 | Slack |
| No Operation | 空操作 |
| Debug Helper | 调试助手 |

</details>

<details>
<summary>LangChain / AI 节点（点击展开）</summary>

| 节点 | 中文名 |
|------|--------|
| AI Agent | AI 智能体 |
| Chain LLM | 基础 LLM 链 |
| Chain Summarization / v2 | 摘要链 |
| Sentiment Analysis | 情感分析 |
| Text Classifier | 文本分类器 |
| Information Extractor | 信息提取器 |
| OpenAI Chat Model | OpenAI 聊天模型 |
| Memory Buffer Window | 窗口缓存记忆 |
| Tool: Code | 代码工具 |
| Tool: HTTP Request | HTTP 请求工具 |
| Tool: Workflow | 工作流工具 |
| Tool: Calculator | 计算器工具 |
| Tool: Wikipedia | Wikipedia 工具 |

</details>

---

## 技术说明

本汉化版对 n8n v1.87.2 进行了三处关键修改：

1. **前端 Bundle 补丁**（`patches/index-D76xStxp.js`）  
   将动态 import 改为 `fetch("/assets/locales/...")` 的静态加载方式，解决了 n8n 官方 Bundle 无法加载自定义语言包的问题。同时内联了 `_reusableBaseText`、`_reusableDynamicImportText` 等常量。

2. **节点类型加载修复**（`patches/node-types.js`）  
   修复了 `getWithSourcePath` 函数，将相对路径换成绝对 `knownNode.sourcePath`，确保每个节点的翻译文件能被正确定位。

3. **完整翻译文件**（`locales/`、`nodes/`、`langchain/`、`credentials/`）  
   涵盖 UI 全局键、核心节点参数、AI 节点参数及凭据字段，翻译文件完全符合 n8n i18n 规范。

---

## 注意事项

- 本项目仅适用于 **n8n v1.87.2**，其他版本的前端 Bundle 文件名不同，补丁不适用。
- 生产部署建议设置 `N8N_ENCRYPTION_KEY` 和修改默认密码。
- 数据持久化通过 Docker volume `n8n_data` 实现，容器删除后数据不丢失。

---

## 许可证

本汉化补丁以 MIT 许可证开源。  
n8n 本体遵循 [Sustainable Use License](https://github.com/n8n-io/n8n/blob/master/LICENSE.md)。

---

<a name="english"></a>
## English

### n8n v1.87.2 Full Chinese (zh-CN) Localization

This repository provides a ready-to-use Docker image of **n8n v1.87.2** with complete Chinese UI localization.

**What's translated:**
- 3,036 UI translation keys (login, sidebar, editor, node panel, etc.)
- 25 core nodes (Code, If, Set, Webhook, HTTP Request, Slack, etc.)
- 13 LangChain/AI nodes (AI Agent, OpenAI Chat Model, LLM Chain, etc.)
- 14 credential types (SMTP, GitHub, Slack, Google Sheets, PostgreSQL, etc.)

**Quick start:**

```bash
git clone https://github.com/szgody/n8n-mcp_cn.git
cd n8n-mcp_cn
docker compose up -d --build
# Open http://localhost:5678
```

**How it works:**

Three patches are applied to `n8nio/n8n:1.87.2`:
1. Frontend bundle patch — switches locale loading from dynamic import to static `fetch()`
2. `node-types.js` patch — fixes translation path resolution using absolute `sourcePath`
3. Full `zh-CN` translation files for UI, nodes, LangChain nodes, and credentials

> **Compatibility:** n8n v1.87.2 only. The bundle filename is version-specific.
