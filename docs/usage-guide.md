# KnowledgeVault 使用教程

> 完整的 KnowledgeVault 工作流使用指南  
> 适用于：刚安装完成，准备开始使用的用户

---

## 目录

1. [系统架构理解](#1-系统架构理解)
2. [第一次使用](#2-第一次使用)
3. [日常使用场景](#3-日常使用场景)
4. [Obsidian 使用技巧](#4-obsidian-使用技巧)
5. [WorkBuddy 自动化说明](#5-workbuddy-自动化说明)
6. [进阶定制](#6-进阶定制)
7. [故障排查](#7-故障排查)

---

## 1. 系统架构理解

### 知识流转路径

```
你的信息来源
    ↓
【摄入层】→ ima / MpClipper / Get笔记 / 手动
    ↓
【原始资料/】← 只进不改（原材料仓库）
    ↓
【AI 编译层】← WorkBuddy 每晚 22:30 自动执行
    ↓
【知识库/】← 摘要 + 概念卡片（精炼后的知识）
    ↓
【输出/】← 每日快报 + 健康检查报告
    ↓
【你来用】← Obsidian 中浏览、搜索、联想
```

### 四个核心目录的职责（必须理解！）

| 目录 | 谁写 | 能不能改 | 说明 |
|------|------|----------|------|
| `原始资料/` | 你 + AI | ❌ 不改 | 原材料，永久存档 |
| `知识库/摘要/` | AI | ⚠️ 谨慎 | AI 编译产物，可人工修正 |
| `知识库/概念/` | AI + 你 | ✅ 可以 | 概念卡片，你可以补充 |
| `思考/` | **只有你** | ✅ 可以 | 个人思考，AI 不写入 |

---

## 2. 第一次使用

### 步骤 1：确认 Vault 已打开

- 打开 Obsidian
- 左下角显示你的 Vault 名称（如 `KnowledgeVault`）
- 如果是首次打开，选择「打开其他仓库」→「打开文件夹为仓库」

### 步骤 2：读 SCHEMA.md

**必须读！** 这是知识库的「宪法」。

在 Obsidian 中打开 `SCHEMA.md`，花 10 分钟读完，重点关注：
- 第二章：Frontmatter 规范（所有笔记的格式标准）
- 第三章：五层结构（AI 编译的输出标准）
- 第四章：标签治理（标签怎么用）

### 步骤 3：创建第一条笔记（手动）

1. 在 Obsidian 中，按 `Ctrl/Cmd + N` 新建笔记
2. 保存到 `思考/` 目录
3. 输入内容，随便写点什么
4. 按 `Ctrl/Cmd + P` → 输入 `Templater: Insert Template`
5. 选择 `tpl-思考.md` 模板
6. 填写 frontmatter（`title`、`tags`、`status`）

**示例：**

```yaml
---
title: "关于自动化审计的思考"
created: 2026-05-26
tags: [审计, 自动化]
status: active
---
```

### 步骤 4：用 ima 同步测试

1. 在微信中，找到一篇想收藏的文章
2. 点击「分享」→ 选择「ima」
3. 等明天早上，打开 Obsidian
4. 检查 `原始资料/文章/` 下是否有新文件
5. 检查 `知识库/摘要/` 下是否生成了摘要

**如果成功**：恭喜！系统已正常工作 ✅  
**如果失败**：见「7. 故障排查」

---

## 3. 日常使用场景

### 场景 1：微信看到好文章

**方式 A：用 ima（推荐）**
1. 微信文章页 → 右上角 `...` → 「分享到 ima」
2. 什么都不用做，等晚上自动同步 + 编译

**方式 B：手动保存 URL**
1. 复制文章 URL
2. 打开 Obsidian，新建笔记到 `原始资料/文章/`
3. 填写 frontmatter，把 URL 填到 `source:` 字段
4. 手动触发编译（对 WorkBuddy 说：「请编译原始资料/文章/XXX.md」）

### 场景 2：刷到好的抖音/B站视频

1. 在 **Get笔记 App** 中搜索该视频
2. Get笔记会自动生成视频摘要
3. 每晚 22:00，launchd 自动同步到 `原始资料/文章/`
4. 22:30，WorkBuddy 自动编译

> **前提**：已完成 Get笔记同步配置（见安装步骤 6）

### 场景 3：手机上看到小红书/公众号

1. 在微信中，收藏该笔记
2. 打开 Obsidian（手机或 PC）
3. 按 `Ctrl/Cmd + P` → 「MpClipper Sync」
4. 手动触发同步（或等 Obsidian Git 自动同步）

### 场景 4：每日知识快报

每天早上 **8:00**，WorkBuddy 会自动生成昨日知识摘要，保存在：

```
输出/问答/知识快报-YYYY-MM-DD.md
```

打开看看，快速回顾昨天学了什么。

如果配置了微信推送，还会直接推送到你的微信。

### 场景 5：搜索知识

**方式 A：Obsidian 内搜索**
- `Ctrl/Cmd + Shift + F`：全局搜索
- `[[` + 概念名：快速跳转（Wikilink）

**方式 B：语义搜索（需配置 Smart Connections）**
- 按 `Ctrl/Cmd + P` → 「Smart Connections: Show Smart View」
- 输入关键词，找语义相关笔记

**方式 C：让 WorkBuddy 搜索**
- 对 WorkBuddy 说：「在知识库中搜索关于 XXX 的内容」

---

## 4. Obsidian 使用技巧

### 快捷键速查

| 快捷键 | 功能 |
|--------|------|
| `Ctrl/Cmd + N` | 新建笔记 |
| `Ctrl/Cmd + E` | 切换编辑/预览模式 |
| `Ctrl/Cmd + P` | 打开命令面板 |
| `Ctrl/Cmd + O` | 快速切换笔记 |
| `Ctrl/Cmd + Shift + F` | 全局搜索 |
| `[[` | 输入 Wikilink（自动补全） |
| `Ctrl/Cmd + T` | 应用模板（Templater） |

### 常用 Dataview 查询

在任意笔记中，可以嵌入以下查询：

**查询所有 `draft` 状态的原始资料：**
```dataview
TABLE title, created, tags
FROM "原始资料"
WHERE status = "draft"
SORT created DESC
```

**查询最近 7 天新增的概念：**
```dataview
TABLE definition, updated
FROM "知识库/概念"
WHERE file.ctime >= date(today) - dur(7 days)
SORT updated DESC
```

**查询带某个标签的所有笔记：**
```dataview
LIST
FROM "" 
WHERE contains(tags, "审计")
SORT file.mtime DESC
```

### Wikilink 最佳实践

1. **概念统一用 Wikilink**：`[[风险导向审计]]` 而不是「风险导向审计」
2. **摘要末尾列出相关概念**：方便跳转
3. **概念卡片的 `related:` 字段**：填相关概念（也是 Wikilink 格式）

---

## 4.5 多平台同步配置（Obsidian Git）

> 如果你在 macOS + Windows 等多台设备上使用 KnowledgeVault，需要配置 Obsidian Git 实现自动同步。

### 原理

```
macOS 编辑笔记
    ↓ Obsidian Git 自动 commit + push
GitHub 远程仓库（私人仓库，免费）
    ↓ Obsidian Git 自动 pull
Windows / 其他设备获取最新内容
```

### 第一步：在 GitHub 创建私人仓库

1. 打开 [https://github.com/new](https://github.com/new)
2. Repository name：`KnowledgeVault`
3. 选择 **Private**（知识库内容私有）
4. **不要**勾选 Initialize，直接点 Create repository
5. 复制仓库地址（SSH 格式，如 `git@github.com:你的用户名/KnowledgeVault.git`）

### 第二步：将本地 Vault 推送到 GitHub

在 macOS 终端执行：

```bash
cd ~/Documents/KnowledgeVault
git init
git remote add origin git@github.com:你的用户名/KnowledgeVault.git
git add .
git commit -m "init: KnowledgeVault 初始提交"
git push -u origin main
```

> **Windows 用户注意**：需要在 GitHub → Settings → SSH and GPG keys 添加 Windows 设备的 SSH 公钥

### 第三步：配置 Obsidian Git 插件（两台设备都要做）

打开 Obsidian → Settings → 找到 Obsidian Git 插件 → 修改以下配置：

| 配置项 | 推荐值 | 说明 |
|--------|--------|------|
| `Vault backup interval` | `10`（分钟） | 每 10 分钟自动 commit + push |
| `Auto pull interval` | `10`（分钟） | 每 10 分钟自动 pull |
| `Auto pull on boot` | ✅ 开启 | Obsidian 启动时自动拉取最新内容 |
| `Commit message` | `sync: {{date}} {{time}}` | 提交信息格式 |
| `Pull updates on startup` | ✅ 开启 | 启动时拉取 |
| `Push on backup` | ✅ 开启 | 备份时自动 push |
| `Pull updates before push` | ✅ 开启 | push 前先 pull，减少冲突 |
| `Merge strategy when pulling` | `merge` | 有冲突时自动合并 |

#### 已为你预设的配置文件

安装脚本会自动将以下配置写入 `.obsidian/plugins/obsidian-git/data.json`：

```json
{
  "autoSaveInterval": 5,
  "autoPullInterval": 10,
  "autoPullOnBoot": true,
  "pullBeforePush": true,
  "disablePopups": true,
  "commitMessage": "sync: {{date}} {{time}}",
  "autoCommitAndPushInterval": 10,
  "autoCommitAndPush": true,
  "autoPush": true,
  "pullOnOpen": true,
  "pushOnClose": true,
  "syncMethod": "merge"
}
```

### 第四步：Windows 设备 clone 仓库

1. 安装 Obsidian + Obsidian Git 插件
2. 安装 Git for Windows：[https://git-scm.com/download/win](https://git-scm.com/download/win)
3. 配置 SSH key：

```bash
# 在 Windows PowerShell 中运行
ssh-keygen -t ed25519 -C "windows@knowledgevault"
# 一路回车，然后将公钥添加到 GitHub：
cat ~/.ssh/id_ed25519.pub | clip
```

4. 打开 [https://github.com/settings/keys](https://github.com/settings/keys) 添加公钥
5. 在 Obsidian 中：「打开其他仓库」→「克隆远程仓库为仓库」
6. 填入 GitHub 仓库地址，选择本地路径完成克隆

### 冲突处理

如果出现冲突（两台设备同时编辑了同一文件）：

1. Obsidian Git 会用 `merge` 策略自动合并
2. 如果自动合并失败，文件中会出现冲突标记：
   ```
   <<<<<<< HEAD
   你的版本
   =======
   远程版本
   >>>>>>> origin/main
   ```
3. 手动编辑解决后，保存，Obsidian Git 会自动重新提交

### 验证同步是否正常

在 macOS 上新建一条测试笔记 → 等待 10 分钟 → 在 Windows 上打开 Obsidian，看是否自动出现该笔记。

---

## 5. WorkBuddy 自动化说明

### 四个自动化任务

| 任务名 | 时间 | 做什么 | 查看日志 |
|--------|------|----------|----------|
| ima → Obsidian 同步 | 每天 21:00 | 从 ima 拉新内容 | `输出/健康检查/ima-sync-log.md` |
| 知识编译 /compile | 每天 22:30 | 格式归一化 → 生成摘要 + 概念 | WorkBuddy 自动化日志 |
| 健康检查 /lint | 每周日 20:00 | 全面体检（合规性、孤岛、断链） | `输出/健康检查/lint-report-YYYY-MM-DD.md` |
| 每日知识摘要 | 每天 08:00 | 生成知识快报 | `输出/问答/知识快报-YYYY-MM-DD.md` |

### 手动触发编译

如果想立即编译某篇资料（不等晚上 22:30），对 WorkBuddy 说：

```
请编译原始资料/文章/XXX.md，
生成摘要到知识库/摘要/，
提取概念到知识库/概念/
```

### 查看自动化执行历史

在 WorkBuddy 中：
1. 打开「自动化」面板
2. 找到对应任务
3. 查看「执行历史」

---

## 6. 进阶定制

### 定制编译提示词

如果你希望 AI 编译时的输出格式更符合你的需求：

1. 打开 WorkBuddy 自动化面板
2. 编辑「知识编译 /compile」任务
3. 修改提示词（参考 `automations/compile-prompt.md`）

**常见定制方向：**
- L4 行动启示：改成更符合你领域的引导问题
- L2 核心观点：调整输出长度和风格
- 概念提取：调整提取逻辑（更细粒度 / 更粗粒度）

### 添加新的标签

1. 打开 `知识库/索引/标签注册表.md`
2. 添加新行：

```markdown
| #你的新标签 | 领域 | 说明文字 | 今天日期 |
```

3. 保存后，即可在笔记中使用该标签

### 添加新的摄入来源

如果你想从其他来源摄入内容（比如 RSS、Notion、Readwise）：

1. 修改 `SCHEMA.md` 第八章，添加新的摄入通道说明
2. 修改 WorkBuddy「知识编译 /compile」任务的提示词，添加格式归一化规则
3. 如果有对应的 API/工具，编写同步脚本（参考 `get-notes-obsidian/sync.py`）

---

## 7. 故障排查

### 问题 1：ima 同步没有执行

**排查步骤：**

1. 检查 `~/.config/ima/client_id` 和 `api_key` 是否存在
2. 手动执行同步：对 WorkBuddy 说「立即执行 ima 同步」
3. 查看日志：`输出/健康检查/ima-sync-log.md`
4. 检查 WorkBuddy 自动化面板，「ima → Obsidian 同步」任务是否启用

### 问题 2：/compile 编译失败

**常见原因：**

1. **YAML 格式错误**（tags 中含 `#` 字符）
   - 打开报错的文件，检查 frontmatter
   - 手动修复 tags 格式（改用 block style：`- 标签`）
2. **文件编码问题**
   - 确保文件是 UTF-8 编码
3. **status 字段缺失**
   - 运行 `normalize_getnotes.py` 重新归一化

### 问题 3：Get笔记同步失败（token 过期）

**症状：**
- `~/Library/Logs/get-notes-sync.log` 中出现 `token invalid` 错误
- macOS 弹出通知：「Get笔记 token 已失效」

**解决方法：**
1. 打开终端
2. 执行：
   ```bash
   cd /Users/<你的用户名>/get-notes-obsidian
   /Users/<你的用户名>/get-notes-env/bin/python sync.py
   ```
3. 浏览器会自动打开登录页
4. 用 Get笔记 App 扫码
5. 登录成功后，token 自动保存，下次定时任务自动恢复

### 问题 4：Obsidian Git 备份失败

**排查步骤：**

1. 检查是否配置了 Git 远程仓库
2. 检查 SSH key 是否配置
3. 手动触发：在 Obsidian 中按 `Ctrl/Cmd + P` → 「Obsidian Git: Commit and Push」

---

## 附录：完整文件清单

安装完成后，你的 Vault 目录结构如下：

```
KnowledgeVault/
├── SCHEMA.md              ← 知识库宪法（必读！）
├── CLAUDE.md              ← AI 协作规范
├── .gitignore
├── 原始资料/
│   ├── 文章/             ← ima/MpClipper/手动 写入
│   ├── 播客/
│   └── 报告/
├── 知识库/
│   ├── 摘要/             ← AI 编译产物
│   ├── 概念/             ← 概念卡片
│   └── 索引/             ← 自动维护的索引
├── 输出/
│   ├── 问答/             ← 每日知识快报
│   └── 健康检查/         ← lint 报告
├── 思考/                 ← 个人思考（AI 不写）
└── 模板/
    ├── tpl-文章.md
    ├── tpl-概念.md
    ├── tpl-日记.md
    └── tpl-思考.md
```

---

**完整体验一次知识流转，就是最好的学习方式。**  
从今天开始，用起来！🚀
