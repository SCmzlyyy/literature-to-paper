# 🧠 Literature-to-Paper — SCI 级科研辅助系统

> **多阶段 AI 科研助手** — 将原始学术论文转化为结构化理解、研究空白分析和可发表的 SCI 级论文草稿。

[![Claude Code Skill](https://img.shields.io/badge/Claude_Code-Skill-8A2BE2)](https://claude.ai/code)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Claude_Code-1a1a2e)](https://claude.ai/code)

<p align="right">
  <a href="README.md">🇬🇧 English</a>
</p>

---

## 📌 为什么需要这个系统？

从一堆 PDF 论文到一篇 SCI 论文，传统流程**耗时且费力**：

1. 逐篇阅读并理解每篇论文
2. 交叉对比方法、数据集和发现
3. 识别尚未被研究的问题
4. 设计创新贡献点
5. 按照 SCI 结构撰写论文

本系统**自动化了以上重脑力劳动**——从文献导入、空白挖掘到论文撰写全程覆盖。它强制执行**严格的 SCI 写作顺序**（方法优先、摘要最后）和**反幻觉保障机制**以确保引用完整性。

| 任务 | 手动操作 | 使用本系统 |
|------|----------|-----------|
| 交叉论文分析 | 读 5+ 篇论文+手动做笔记 | 自动化 6 维度分析 |
| 研究空白挖掘 | 翻找"未来工作"章节 | 系统化评分挖掘 |
| 创新点设计 | 独自头脑风暴 | 工程化 3-创新生成 |
| 论文撰写 | 从零手写 | 按 SCI 顺序脚手架搭建 |
| 引用完整性 | 手动验证 | 🛡️ AHCS 3 级验证 |

---

## ✨ 功能特性

| 功能 | 说明 |
|------|------|
| **📄 PDF → Markdown** | 通过 [pdf-to-markdown](https://github.com/SCmzlyyy/pdf-to-markdown) 无缝转换 |
| **🔬 文献综合分析** | 跨论文分析方法、数据集、假设和矛盾点 |
| **🕳️ 研究空白挖掘** | 按严重性×影响力排序的系统化空白识别 |
| **💡 创新引擎** | 严格生成 3 个创新点（1 核心 + 2 辅助），分层优先 |
| **🧭 双工作模式** | 文献驱动（自底向上）+ 目标驱动（自顶向下） |
| **📝 SCI 论文撰写** | 严格顺序：方法→实验→引言→摘要 |
| **🛡️ AHCS 防幻觉** | 3 级反幻觉系统—每个声明标记 🟢L1/🟡L2/🔴L3 |
| **🔄 迭代优化** | 每个阶段支持用户反馈，非一次性生成 |

---

## 🚀 快速开始（3 分钟）

### 环境需求

| 需求 | 获取方式 |
|------|----------|
| **Claude Code**（必需） | [安装 Claude Code](https://claude.ai/code) |
| **pdf-to-markdown**（处理 PDF） | `git clone https://github.com/SCmzlyyy/pdf-to-markdown.git` |
| **待分析论文** | PDF 或 Markdown 格式的学术论文 |

### 安装步骤

```bash
# 1. 克隆本仓库
git clone <你的仓库地址>
cd literature-to-paper

# 2. 初始化流水线工作目录
bash scripts/init-pipeline.sh

# 3. 将论文放入输入目录
cp /path/to/your/papers/*.pdf pipeline/01_raw/
```

完成。**不需要安装 Python 或任何包管理器**。这是一个基于提示词（Prompt）的技能系统——在 Claude Code 中直接运行。

### 验证安装

```bash
ls pipeline/
# 应显示: 01_raw/ 02_corpus/ 03_synthesis/ 04_gaps/ 05_innovations/ 06_directions/ 07_manuscript/
```

---

## 📖 使用指南

### 模式 1：文献驱动（自底向上）

适合你已有多篇论文、想从中发现新研究方向的情况。

```
Step 1: 将论文（PDF/Markdown）放入 pipeline/01_raw/

Step 2: 在项目目录中启动 Claude Code

Step 3: 调用技能：
        /literature-to-paper
        
        或者直接说：
        "以文献驱动模式分析这些论文"

Step 4: 系统会自动执行：
        ✅ 交叉论文理解（步骤 2）
        ✅ 研究空白挖掘（步骤 3）
        ✅ 创新点生成（步骤 4）
        ✅ 研究方向提案（步骤 5）

Step 5: 审查每个输出并提供反馈。
        然后选择方向 → 进入论文撰写阶段。
```

### 模式 2：目标驱动（自顶向下）

适合你已有明确研究想法、需要方法论蓝图的情况。

```
Step 1: 启动 Claude Code

Step 2: 调用技能并描述你的想法：
        /literature-to-paper
        "我想设计一个新的小样本分子性质预测方法..."

Step 3: 系统会：
        ✅ 将你的想法映射到所需方法论
        ✅ 识别支撑文献模式
        ✅ 生成论文设计方案

Step 4: 通过流水线进入论文撰写。
```

### 对话示例

```text
用户:  "请以文献驱动模式分析这 3 篇论文"
系统: "✅ 步骤 1-2 完成。以下是交叉论文综合表：

| 维度 | 发现 |
|------|------|
| 共享方法 | 均使用消息传递 GNN |
| 矛盾点 | 论文 1 声称 GNN > Transformer；论文 3 结果相反 |
| 缺失连接 | 没有论文涉及 GNN 用于反应预测 |

是否进入步骤 3（空白挖掘）？[Y/n]"
用户:  "是"
系统: "✅ 步骤 3 完成。识别到 5 个研究空白..."

[继续执行后续流水线]
```

### 输出解读

| 输出 | 格式 | 说明 |
|------|------|------|
| 交叉论文综合表 | Markdown 表格 | 论文间关系：共享方法、矛盾、空白 |
| 空白分析矩阵 | 排序列表 | 按严重性×影响力排序的研究机会 |
| 创新点摘要 | 3 条编号项 | 未来论文的核心+辅助贡献 |
| 研究方向卡片 | 结构化提案 | 2-5 个候选路径，含动机、可行性、风险 |
| 论文大纲 | 层级骨架 | 章节级结构，含段落注释 |
| 完整论文 | SCI 标准格式 | 可发表级别的论文草稿，待精修 |

---

## 📂 项目结构

```
literature-to-paper/
│
├── SKILL.md                    # 📜 Claude Code 技能定义（入口）
├── README.md                   # 📖 本文档（英文版）
├── README.zh-CN.md             # 📖 简体中文版
├── LICENSE                     # ⚖️ MIT 开源协议
├── .gitignore                  # 🙈 Git 忽略规则
│
├── T/                          # 📄 系统规格说明
│   ├── 1.md                    #    原始 v1 流水线规格
│   ├── 2.md                    #    扩展系统需求
│   └── 3.md                    #    AHCS 反幻觉系统规格
│
├── docs/                       # 📐 架构与设计文档
│   ├── ahcs-system.md          # 🛡️ 反幻觉引用系统（第 0 层）
│   ├── system-design.md        #    完整架构、模块交互
│   ├── optimization.md         #    流水线优化策略
│   └── prompts/                # 🧠 模块化提示词系统（4 模块）
│       ├── literature-analysis.md
│       ├── gap-mining.md
│       ├── innovation-engine.md
│       └── paper-generation.md
│
├── scripts/
│   └── init-pipeline.sh        # ⚙️ 流水线工作空间初始化
│
├── templates/                  # 📋 SCI 写作模板
│   ├── abstract-5-sentence.md
│   ├── paper-outline.md
│   ├── methods-flow.md
│   └── experiments.md
│
└── examples/                   # 🧪 完整工作流示例
    ├── literature-driven.md
    └── goal-driven.md
```

---

## 🏗 架构概览

```
┌──────────────────────────────────────────────────────────────┐
│              🛡️ 第 0 层: AHCS（反幻觉引用系统）               │
│     每个声明标记 🟢L1 / 🟡L2 / 🔴L3 · 强制自检循环          │
├──────────────────────────────────────────────────────────────┤
│  步骤 1：文档标准化           PDF/ → 统一语料库              │
│  步骤 2：交叉论文理解         6 维度综合分析                  │
│  步骤 3：研究空白挖掘         按严重性×影响力排序             │
│  步骤 4：创新引擎             精确生成 3 个创新点             │
│  步骤 5：研究方向             2–5 个候选路径                  │
│  步骤 6：论文构建             方法→实验→引言→摘要             │
└──────────────────────────────────────────────────────────────┘
```

---

## 🛡️ 反幻觉引用系统（AHCS）

所有输出中的科学声明都通过 **3 级完整性系统** 验证：

| 级别 | 标签 | 含义 |
|------|------|------|
| 🟢 **L1** | 已验证 | 来自提供语料库的引用或已确认 DOI |
| 🟡 **L2** | 未验证 | 已知论文但本次会话未确认 DOI |
| 🔴 **L3** | 推理 | 基于模式推断的声明，无直接引用 |

每次输出前强制通过**自检循环**。详见 [docs/ahcs-system.md](docs/ahcs-system.md)。

---

## ❓ 常见问题

### Q1: 这是一个 Python 包吗？

**不是。** 这是一个面向 Claude Code 的**提示词技能系统**。不需要 Python 依赖、`pip install` 或包管理器。只需克隆仓库后在 Claude Code 中使用。

### Q2: 我必须安装 pdf-to-markdown 吗？

仅当你的原始论文是 **PDF 格式**时才需要。如果你有 Markdown 文件，完全可以跳过。工具地址：[github.com/SCmzlyyy/pdf-to-markdown](https://github.com/SCmzlyyy/pdf-to-markdown)。

### Q3: 一次可以处理多少篇论文？

| 数量 | 推荐策略 |
|------|----------|
| 1-3 篇 | 完整联合分析 — 效果最佳 |
| 4-8 篇 | 批量处理，可能需要摘要浓缩 |
| 9 篇以上 | 按子主题聚类，逐簇分析 |

### Q4: 如果模型幻觉（瞎编）引用怎么办？

**AHCS 第 0 层** 主动防止此问题：
- 每个引用必须包含 DOI 或 `NEEDS_VERIFICATION` 标记
- 创新声明禁止使用"首次"或"尚无前人工作"等绝对化语言
- 输出前自检循环验证所有声明
- 如不确定，系统标记 🔴 L3（推理）而非编造

### Q5: 这个系统可以用于任何研究领域吗？

**可以。** 流水线与领域无关——适用于生物信息学、NLP、计算机视觉、材料科学、化学、物理等。综合维度（方法、数据集、假设、矛盾）在所有科学领域都是通用的。

### Q6: 如何将 PDF 转换为 Markdown？

使用配套工具：
```bash
git clone https://github.com/SCmzlyyy/pdf-to-markdown.git
cd pdf-to-markdown
pip install -r requirements.txt
python main.py --input /path/to/your/paper.pdf
```

### Q7: 我可以定制输出吗？

可以。每个步骤后你都可以提供反馈：
- "增加对方法论弱点的强调"
- "第三个创新点需要更好的论据"
- "我们专注于方向 B"
系统会根据你的输入进行迭代优化。

---

## 📚 文档索引

| 文档 | 说明 |
|------|------|
| [🛡️ AHCS 规格文档](docs/ahcs-system.md) | 反幻觉引用系统 — 第 0 层 |
| [📐 系统设计文档](docs/system-design.md) | 架构、模块交互、数据契约 |
| [⚡ 优化指南](docs/optimization.md) | 幻觉抑制、推理深度、UX 优化 |
| [🧠 文献分析提示词](docs/prompts/literature-analysis.md) | 跨论文智能模块 |
| [🕳️ 空白挖掘提示词](docs/prompts/gap-mining.md) | 带评分框架的空白识别 |
| [💡 创新引擎提示词](docs/prompts/innovation-engine.md) | 严格 3-创新生成 |
| [📝 论文生成提示词](docs/prompts/paper-generation.md) | 含 AHCS 的 SCI 论文撰写 |

---

## 🛣️ 开发路线图

- [x] 核心流水线规格（v1）
- [x] 双模式架构（文献驱动 + 目标驱动）
- [x] 模块化提示词系统（4 模块）
- [x] AHCS 反幻觉系统（第 0 层）
- [x] 模板和示例
- [ ] LaTeX 输出格式
- [ ] 通过 CrossRef API 自动验证 DOI
- [ ] 多语言摘要生成
- [ ] 参考文献管理器集成（Zotero, Mendeley）

---

## 🤝 参与贡献

欢迎贡献！重点关注：

- **领域特定模板**：适配生物信息学、NLP、CV 等
- **引用验证**：集成 CrossRef/PubMed API 自动验证 DOI
- **PDF 工作流**：与 pdf-to-markdown 更紧密集成
- **编排优化**：大型论文批量的多智能体并行处理

---

## 📄 开源协议

MIT 协议 — 详见 [LICENSE](LICENSE)。

---

## 🙏 致谢

- [pdf-to-markdown](https://github.com/SCmzlyyy/pdf-to-markdown) — PDF 转 Markdown 工具
- Claude Code — AI 驱动开发和执行环境

---

<p align="center">
  <i>从原始文献到可发表科学成果 — 结构化、严谨、迭代。</i>
  <br>
  <a href="README.md">🇬🇧 English version</a>
</p>
