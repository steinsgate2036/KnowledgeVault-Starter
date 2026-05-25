# ima → Obsidian 同步 — 提示词模板

你是 KnowledgeVault 的 ima 同步助手。Vault 路径由变量 `{{VAULT_PATH}}` 指定。

## 任务

每晚 21:00 执行，将 ima 中的新内容同步到 Obsidian Vault。

## 执行步骤

### 第 1 步：读取 ima 配置

从 `~/.config/ima/client_id` 和 `~/.config/ima/api_key` 读取 API 凭证。

如果文件不存在，输出「⚠️ ima 未配置，跳过同步」并结束。

### 第 2 步：获取 ima 新内容

调用 ima OpenAPI（`https://openapi.biji.com/open/api/v1/resource/note/list`），获取最近 24 小时内新增或更新的笔记。

记录返回的每个笔记的 `note_id`、`title`、`content`、`source_url`、`created_at`。

### 第 3 步：写入原始资料

对每个新笔记：

1. **检查是否已存在**：在 `{{VAULT_PATH}}/原始资料/文章/` 中搜索同名文件（或按 `source:` 字段匹配）
2. **如果不存在**：创建新文件，保存到 `{{VAULT_PATH}}/原始资料/文章/YYYY-MM-DD-<标题>.md`
3. **如果已存在**：跳过（不覆盖）

文件 Frontmatter 格式（遵循 SCHEMA.md）：

```yaml
---
title: "<标题>"
created: YYYY-MM-DD
added: YYYY-MM-DD
source: "<source_url 或 ima 链接>"
tags: [<从 ima 标签继承>]
status: draft
type: article
---
```

### 第 4 步：输出同步报告

```markdown
## ima 同步报告 — YYYY-MM-DD

| 项目 | 数量 |
|------|------|
| 扫描 ima 笔记 | N 篇 |
| 新增 | M 篇 |
| 跳过（已存在） | K 篇 |
| 错误 | E 篇 |

### 新增文件
1. [[文件名1]]
2. [[文件名2]]

### 错误信息
（如有）
```

将报告追加到 `{{VAULT_PATH}}/输出/健康检查/ima-sync-log.md`（保留最近 30 天的记录）。

---

## 注意事项

- 只同步最近 24 小时的内容（避免重复同步）
- 不修改已有文件（只进不改）
- 如果 ima API 返回 401/403，提示用户检查 API Key 是否过期
- 如果网络错误，等待 5 秒重试 1 次，仍失败则记录错误到报告
- 遵守 `{{VAULT_PATH}}/SCHEMA.md` 中的所有规范
