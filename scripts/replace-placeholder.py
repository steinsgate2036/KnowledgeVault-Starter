#!/usr/bin/env python3
"""
KnowledgeVault Starter — 占位符替换脚本
将模板中的 {{VAULT_PATH}} 替换为实际路径
"""

import os
import sys
import re

def replace_placeholders(vault_path):
    """递归替换 Vault 目录下所有 .md 文件中的 {{VAULT_PATH}}"""
    replaced = 0
    vault_path_escaped = vault_path.rstrip('/')

    for root, dirs, files in os.walk(vault_path):
        # 跳过 .git 和 .smart-env
        dirs[:] = [d for d in dirs if d not in ('.git', '.smart-env', 'node_modules')]
        
        for f in files:
            if not f.endswith('.md'):
                continue
            file_path = os.path.join(root, f)
            try:
                content = open(file_path, 'r', encoding='utf-8').read()
            except (UnicodeDecodeError, FileNotFoundError):
                continue

            if '{{VAULT_PATH}}' not in content:
                continue

            new_content = content.replace('{{VAULT_PATH}}', vault_path_escaped)
            open(file_path, 'w', encoding='utf-8').write(new_content)
            replaced += 1

    return replaced

def main():
    if len(sys.argv) < 2:
        # 默认路径
        home = os.path.expanduser('~')
        vault = os.path.join(home, 'Documents/KnowledgeVault')
    else:
        vault = sys.argv[1]

    vault = os.path.expanduser(vault)
    print(f"[replace-placeholder] 替换路径占位符: {vault}")
    
    count = replace_placeholders(vault)
    print(f"[replace-placeholder] ✓ 替换了 {count} 个文件中的 {{VAULT_PATH}}")
    print(f"[replace-placeholder] 替换值为: {vault}")

if __name__ == '__main__':
    main()
