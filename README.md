# 🧠 Literature-to-Paper — SCI-Level Research Skill System

> **A multi-stage AI research assistant** — transform raw academic papers into structured understanding, research gaps, and publishable SCI-style manuscripts.

[![Claude Code Skill](https://img.shields.io/badge/Claude_Code-Skill-8A2BE2)](https://claude.ai/code)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Claude_Code-1a1a2e)](https://claude.ai/code)

<p align="right">
  <a href="README.zh-CN.md">🇨🇳 简体中文</a>
</p>

---

## 📌 Why Literature-to-Paper?

Writing a scientific paper from a pile of PDFs is **time-consuming and mentally exhausting**. You need to:

1. Read and understand each paper
2. Cross-compare methods, datasets, and findings
3. Identify research gaps nobody has addressed
4. Design novel contributions
5. Write a structured SCI manuscript

This skill system **automates the heavy lifting** — from literature ingestion through gap mining to paper drafting. It enforces **strict SCI writing order** (Methods first, Abstract last) and **anti-hallucination safeguards** to ensure citation integrity.

| Task | Doing it manually | With this system |
|------|------------------|------------------|
| Cross-paper synthesis | Read 5+ papers, take notes, build table | Automatic 6-dimension analysis |
| Gap identification | Skim for "future work" sections | Systematic mining with rubric scoring |
| Innovation design | Brainstorm alone | Engineered 3-innovation generation |
| Paper drafting | Write from scratch | Scaffolded in strict SCI order |
| Citation integrity | Manual verification | 🛡️ AHCS 3-level validation |

---

## ✨ Features

| Feature | Description |
|---------|-------------|
| **📄 PDF → Markdown** | Seamless conversion via [pdf-to-markdown](https://github.com/SCmzlyyy/pdf-to-markdown) |
| **🔬 Literature Synthesis** | Cross-paper analysis: methods, datasets, assumptions, contradictions |
| **🕳️ Research Gap Mining** | Systematic identification ranked by severity × impact potential |
| **💡 Innovation Engine** | Generates exactly 3 innovations (1 core + 2 auxiliary) with strict hierarchy |
| **🧭 Dual Working Modes** | Literature-driven (bottom-up) + Goal-driven (top-down) |
| **📝 SCI Paper Drafting** | Full manuscript in strict order: Methods → Experiments → Introduction → Abstract |
| **🛡️ AHCS Citation Integrity** | 3-level anti-hallucination system — every claim tagged 🟢L1/🟡L2/🔴L3 |
| **🔄 Iterative Refinement** | Feedback-driven improvement at every stage, never one-shot |

---

## 🚀 Quick Start (3 Minutes)

### What You Need

| Requirement | How to Get It |
|-------------|---------------|
| **Claude Code** (required) | [Install Claude Code](https://claude.ai/code) |
| **pdf-to-markdown** (for PDFs) | `git clone https://github.com/SCmzlyyy/pdf-to-markdown.git` |
| **Papers to analyze** | Your PDF or Markdown academic papers |

### Installation

```bash
# 1. Clone this repository
git clone <your-repo-url>
cd literature-to-paper

# 2. Initialize the pipeline workspace
bash scripts/init-pipeline.sh

# 3. Place your papers in the input directory
cp /path/to/your/papers/*.pdf pipeline/01_raw/
```

That's it. No Python dependencies, no package managers. This is a **prompt-based skill system** — it runs inside Claude Code.

### Verify Setup

```bash
ls pipeline/
# Should show: 01_raw/ 02_corpus/ 03_synthesis/ 04_gaps/ 05_innovations/ 06_directions/ 07_manuscript/
```

---

## 📖 Usage Guide

### Mode 1: Literature-Driven (Bottom-Up)

Use when you have a collection of papers and want to discover what novel research directions emerge.

```
Step 1: Place papers (PDF/Markdown) into pipeline/01_raw/

Step 2: Launch Claude Code in the project directory

Step 3: Invoke the skill:
        /literature-to-paper
        
        Or just say:
        "Analyze these papers in literature-driven mode"

Step 4: The system will work through:
        ✅ Cross-paper understanding (Step 2)
        ✅ Gap mining (Step 3)
        ✅ Innovation generation (Step 4)
        ✅ Research direction proposals (Step 5)

Step 5: Review each output and provide feedback.
        Then select a direction → paper drafting begins.
```

### Mode 2: Goal-Driven (Top-Down)

Use when you already have a research idea and need a methodology blueprint.

```
Step 1: Launch Claude Code

Step 2: Invoke the skill and describe your idea:
        /literature-to-paper
        "I want to design a method for few-shot molecular property prediction..."

Step 3: The system will:
        ✅ Map your idea to required methodologies
        ✅ Identify supporting literature patterns
        ✅ Generate a paper design blueprint

Step 4: Proceed through the pipeline to paper drafting.
```

### Example Session

```text
User:  "Please analyze these 3 papers in literature-driven mode"
System: "✅ Step 1-2 complete. Here is the Cross-Paper Synthesis Table:

| Dimension | Finding |
|-----------|---------|
| Shared Methods | All use message-passing GNNs |
| Contradictions | Paper 1 claims GNN > Transformer; Paper 3 shows opposite |
| Missing Links | No paper addresses reaction prediction with GNNs |

Proceed to Step 3 (Gap Mining)? [Y/n]"
User:  "Yes"
System: "✅ Step 3 complete. 5 research gaps identified..."

[continues through pipeline]
```

### Interpreting Outputs

| Output | Format | What It Tells You |
|--------|--------|-------------------|
| Cross-Paper Synthesis Table | Markdown table | How papers relate: shared methods, contradictions, gaps |
| Gap Analysis Matrix | Ranked list | Prioritized research opportunities with severity × impact scores |
| Innovation Summary | 3 numbered items | Core + auxiliary contributions for your future paper |
| Research Direction Cards | Structured proposals | 2-5 candidate paths; each with motivation, feasibility, risks |
| Paper Outline | Hierarchical skeleton | Section-by-section structure with paragraph annotations |
| Full Manuscript | Complete SCI draft | Publishable-quality manuscript ready for refinement |

---

## 📂 Project Structure

```
literature-to-paper/
│
├── SKILL.md                    # 📜 Claude Code skill definition (entry point)
├── README.md                   # 📖 This documentation (English)
├── README.zh-CN.md             # 📖 简体中文文档
├── LICENSE                     # ⚖️ MIT License
├── .gitignore                  # 🙈 Git ignore rules
│
├── T/                          # 📄 System specifications
│   ├── 1.md                    #    Original v1 pipeline spec
│   ├── 2.md                    #    Extended system requirements
│   └── 3.md                    #    AHCS anti-hallucination spec
│
├── docs/                       # 📐 Architecture & design
│   ├── ahcs-system.md          # 🛡️ Anti-Hallucination Citation System (Layer 0)
│   ├── system-design.md        #    Full architecture, module interactions
│   ├── optimization.md         #    Pipeline optimization strategies
│   └── prompts/                # 🧠 Modular prompt system (4 modules)
│       ├── literature-analysis.md
│       ├── gap-mining.md
│       ├── innovation-engine.md
│       └── paper-generation.md
│
├── scripts/
│   └── init-pipeline.sh        # ⚙️ Pipeline workspace initializer
│
├── templates/                  # 📋 SCI writing templates
│   ├── abstract-5-sentence.md
│   ├── paper-outline.md
│   ├── methods-flow.md
│   └── experiments.md
│
└── examples/                   # 🧪 Complete workflow examples
    ├── literature-driven.md
    └── goal-driven.md
```

---

## 🏗 Architecture Overview

```
┌──────────────────────────────────────────────────────────────┐
│              🛡️ LAYER 0: AHCS (Anti-Hallucination)          │
│     Every claim tagged 🟢L1 / 🟡L2 / 🔴L3 · Self-review    │
├──────────────────────────────────────────────────────────────┤
│  Step 1: Document Standardization   PDF/ → unified corpus    │
│  Step 2: Cross-Paper Understanding   6-dimension synthesis   │
│  Step 3: Research Gap Mining        Severity × Impact rank   │
│  Step 4: Innovation Engine          Exactly 3 innovations    │
│  Step 5: Research Directions        2–5 candidate paths      │
│  Step 6: Paper Construction         Methods→Exp→Intro→Abs    │
└──────────────────────────────────────────────────────────────┘
```

---

## 🛡️ Anti-Hallucination System (AHCS)

All scientific claims in the output are validated through a **3-level integrity system**:

| Level | Label | Meaning |
|-------|-------|---------|
| 🟢 **L1** | Verified | Citation from provided corpus or confirmed DOI |
| 🟡 **L2** | Unverified | Known paper but DOI not confirmed in-session |
| 🔴 **L3** | Inference | Pattern-derived claim, no direct citation available |

Every output passes a **mandatory self-review loop** before delivery. See [docs/ahcs-system.md](docs/ahcs-system.md) for full specification.

---

## ❓ Frequently Asked Questions

### Q1: Is this a Python package?

**No.** This is a **prompt-based skill system** for Claude Code. It requires no Python dependencies, no `pip install`, and no package management. Just clone the repo and use it inside Claude Code.

### Q2: Do I need the pdf-to-markdown tool?

Only if your source papers are in **PDF format**. If you have Markdown files, you can skip it entirely. The tool is available at [github.com/SCmzlyyy/pdf-to-markdown](https://github.com/SCmzlyyy/pdf-to-markdown).

### Q3: How many papers can I process at once?

| Count | Recommended Strategy |
|-------|---------------------|
| 1-3 | Full joint analysis — best results |
| 4-8 | Batch processing, may need summarization |
| 9+ | Cluster by subtopic, analyze per cluster |

### Q4: What if the model hallucinates a citation?

The **AHCS Layer 0** actively prevents this:
- Every citation must include a DOI or `NEEDS_VERIFICATION` marker
- Innovation claims cannot use "first ever" or "no prior work" language
- A self-review loop validates all claims before output
- If uncertain, the system marks 🔴 L3 (inference) instead of fabricating

### Q5: Can I use this for any research field?

**Yes.** The pipeline is domain-agnostic — it works for bioinformatics, NLP, computer vision, materials science, chemistry, physics, and more. The synthesis dimensions (methods, datasets, assumptions, contradictions) are universal across scientific fields.

### Q6: How do I convert PDFs to Markdown?

Use the companion tool:
```bash
git clone https://github.com/SCmzlyyy/pdf-to-markdown.git
cd pdf-to-markdown
pip install -r requirements.txt
python main.py --input /path/to/your/paper.pdf
```

### Q7: Can I customize the output?

Yes. After each step, you can provide feedback:
- "Add more emphasis on methodological weaknesses"
- "The third innovation needs better justification"
- "Let's focus on Direction B instead"
The system refines iteratively based on your input.

---

## 📚 Documentation Index

| Document | Description |
|----------|-------------|
| [🛡️ AHCS Specification](docs/ahcs-system.md) | Anti-Hallucination Citation System — Layer 0 |
| [📐 System Design](docs/system-design.md) | Architecture, module interactions, data contracts |
| [⚡ Optimization Guide](docs/optimization.md) | Hallucination reduction, reasoning depth, UX |
| [🧠 Literature Analysis Prompt](docs/prompts/literature-analysis.md) | Cross-paper intelligence module |
| [🕳️ Gap Mining Prompt](docs/prompts/gap-mining.md) | Gap identification with rubric scoring |
| [💡 Innovation Engine Prompt](docs/prompts/innovation-engine.md) | Strict 3-innovation generation |
| [📝 Paper Generation Prompt](docs/prompts/paper-generation.md) | SCI manuscript drafting with AHCS |

---

## 🛣️ Roadmap

- [x] Core pipeline specification (v1)
- [x] Dual-mode architecture (literature-driven + goal-driven)
- [x] Modular prompt system (4 modules)
- [x] AHCS anti-hallucination system (Layer 0)
- [x] Templates and examples
- [ ] LaTeX output format
- [ ] DOI auto-validation via CrossRef API
- [ ] Multi-language abstract generation
- [ ] Reference manager integration (Zotero, Mendeley)

---

## 🤝 Contributing

Contributions are welcome! Areas to focus on:

- **Domain-specific templates**: Adapt the pipeline for bioinformatics, NLP, CV, etc.
- **Citation verification**: Integrate CrossRef/PubMed APIs for automatic DOI validation
- **PDF workflow**: Tighter integration with pdf-to-markdown
- **Orchestration**: Multi-agent parallel processing for large paper batches

---

## 📄 License

MIT License — see [LICENSE](LICENSE) for details.

---

## 🙏 Acknowledgments

- [pdf-to-markdown](https://github.com/SCmzlyyy/pdf-to-markdown) — PDF to Markdown conversion tool
- Claude Code — AI-powered development and execution environment

---

<p align="center">
  <i>From raw literature to publishable science — structured, rigorous, iterative.</i>
  <br>
  <a href="README.zh-CN.md">🇨🇳 简体中文版</a>
</p>
