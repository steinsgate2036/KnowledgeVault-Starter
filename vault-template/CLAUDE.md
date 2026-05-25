# CLAUDE.md — KnowledgeVault AI 协作规范

## 项目身份

这是一个基于 Karpathy 四阶段工作流的 AI 驱动个人知识管理系统。

- **Vault 根目录**：{{VAULT_PATH}}
- **知识库规范**：见 SCHEMA.md（同级文件）
- **Obsidian 仓库**：使用 Obsidian 作为本地知识库前端

## 目录结构速览

```
原始资料/       ← 只进不改。文章/ 播客/ 报告/
知识库/         ← AI 编译产物。摘要/ 概念/ 索引/
输出/           ← 运行时输出。问答/ 健康检查/
思考/           ← 个人思考（AI 不写入）
模板/           ← Obsidian 模板文件
SCHEMA.md       ← 知识库宪法
CLAUDE.md       ← 本文件
```

## 操作规则

### 绝对不能做的事
- ❌ 不要往 `思考/` 目录写任何东西（这是用户专属空间）
- ❌ 不要修改 `原始资料/` 中已有文件的内容（只进不改）
- ❌ 不要在 `知识库/` 中修改用户手写的内容
- ❌ 不要删除任何文件，除非用户明确要求

### 应该做的事
- ✅ 阅读 `SCHEMA.md` 了解完整规范后再操作
- ✅ 往 `原始资料/` 写入新内容（从 ima 同步、网页抓取等）
- ✅ 往 `知识库/摘要/` 和 `知识库/概念/` 写入 AI 编译产物
- ✅ 往 `输出/` 写入运行时生成的内容
- ✅ 更新 `知识库/索引/` 中的索引文件
- ✅ 所有新建文件必须包含完整 YAML Frontmatter

### Frontmatter 必填字段
每个 Markdown 文件必须包含：
```yaml
---
title: "标题"
created: YYYY-MM-DD
tags: [至少1个标签]
status: draft | compiled | reviewed | archived | active
---
```

## 与 WorkBuddy 的关系

- **WorkBuddy** 是主要调度引擎（定时任务、ima 同步、自动化）
- **Claude Code** 是辅助工具（手动触发、复杂分析、临时任务）
- 两者共享同一个 Vault，通过文件系统协同
- 如果 WorkBuddy 自动化已在运行，避免同时操作同一批文件

## 常用操作

### 从 URL 摄入文章
```
请将 <URL> 的内容保存到原始资料/文章/，按 SCHEMA.md 规范添加 Frontmatter
```

### 编译特定资料
```
请编译原始资料/文章/<文件名>.md，生成摘要到知识库/摘要/，提取概念到知识库/概念/
```

### 搜索知识库
```
在知识库中搜索关于 <关键词> 的内容
```

### 健康检查
```
对知识库执行健康检查，输出报告到 输出/健康检查/
```

---

## 模板用户配置提示

> 使用此模板前，请将本文档中所有的 `{{VAULT_PATH}}` 替换为你的实际 Vault 路径，例如：
> - macOS: `/Users/<你的用户名>/Documents/KnowledgeVault`
> - Windows: `C:\Users\<你的用户名>\Documents\KnowledgeVault`
>
> 同时更新 SCHEMA.md 中「七、Vault 路径配置」章节的 `{{VAULT_PATH}}`。
