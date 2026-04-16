#!/usr/bin/env python3
"""
调研摘要生成脚本
自动扫描 references/research/ 目录下的所有 md 文件，生成调研质量摘要
"""

import os
import re
from pathlib import Path

def count_sources(file_path):
    """统计文件中的来源数量"""
    with open(file_path, 'r', encoding='utf-8') as f:
        content = f.read()

    # 统计URL数量
    urls = re.findall(r'https?://[^\s>]+', content)
    # 统计引用标记
    citations = re.findall(r'\[([^\]]+)\]', content)

    return len(urls) + len(citations)

def analyze_research_files(skill_dir):
    """分析所有调研文件"""
    research_dir = Path(skill_dir) / "references" / "research"
    if not research_dir.exists():
        return {}

    results = {}

    for file_path in research_dir.glob("*.md"):
        file_name = file_path.name
        source_count = count_sources(file_path)

        # 读取文件内容，提取关键发现
        with open(file_path, 'r', encoding='utf-8') as f:
            content = f.read()

        # 简单提取前3个关键点作为示例
        lines = content.split('\n')
        key_points = []
        for line in lines[:10]:  # 只看前10行
            if line.strip() and not line.startswith('#'):
                if len(line) > 50:  # 长度超过50字符的行可能是关键点
                    key_points.append(line.strip()[:100] + "...")
                    if len(key_points) >= 3:
                        break

        results[file_name] = {
            'source_count': source_count,
            'key_points': key_points
        }

    return results

def generate_summary(skill_dir):
    """生成调研质量摘要"""
    research_results = analyze_research_files(skill_dir)

    if not research_results:
        return "没有找到调研文件"

    summary = []
    summary.append("┌──────────────────┬──────────┬──────────────────────────┐")
    summary.append("│ Agent            │ 来源数量  │ 关键发现                  │")
    summary.append("├──────────────────┼──────────┼──────────────────────────┤")

    for file_name, data in research_results.items():
        agent_name = file_name.split('-')[1].replace('.md', '').title()
        source_count = data['source_count']
        key_points = data['key_points']

        # 简化文件名显示
        display_name = agent_name

        # 关键发现合并显示
        discoveries = " | ".join(key_points) if key_points else "无关键发现"

        summary.append(f"│ {display_name:<16} │ {source_count:<8} │ {discoveries:<25} │")

    summary.append("└──────────────────┴──────────┴──────────────────────────┘")

    return "\n".join(summary)

if __name__ == "__main__":
    import sys
    if len(sys.argv) > 1:
        skill_dir = sys.argv[1]
        print(generate_summary(skill_dir))
    else:
        print("用法: python3 merge_research.py <skill目录>")