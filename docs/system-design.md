# 📐 System Design Document — Literature-to-Paper AI Skill System

> **Version**: 1.0.0  
> **Design Type**: Modular Layered Architecture  
> **Target Platform**: Claude Code Skill System  
> **Last Updated**: 2026-06-28

---

## 1. Architecture Overview

### 1.1 Design Philosophy

The system is designed around **five principles**:

| # | Principle | Rationale |
|---|-----------|-----------|
| 1 | **Layer isolation** | Each layer has a single responsibility and communicates through well-defined interfaces |
| 2 | **Pipeline determinism** | Order of execution is fixed; no skipping stages ensures output quality |
| 3 | **Iterative refinement** | Every layer output can be fed back for improvement before proceeding |
| 4 | **Modular prompts** | Each layer has its own dedicated prompt, enabling independent optimization |
| 5 | **Citation integrity** | Zero tolerance for hallucinated references at every stage |

### 1.2 High-Level Architecture

```
┌──────────────────────────────────────────────────────────────┐
│                     PRESENTATION LAYER                        │
│         Claude Code CLI / Skill Invocation                    │
│    /literature-to-paper  |  "write a paper from..."           │
└──────────────────────────┬───────────────────────────────────┘
                           │
┌──────────────────────────▼───────────────────────────────────┐
│                    ORCHESTRATION LAYER                         │
│         Pipeline Controller (enforces mandatory order)        │
│         ┌──────┐ ┌──────┐ ┌──────┐ ┌──────┐ ┌──────┐        │
│         │Step 1│→│Step 2│→│Step 3│→│Step 4│→│Step 5│→Step 6 │
│         └──────┘ └──────┘ └──────┘ └──────┘ └──────┘        │
│            ↕ feedback  ↕ feedback  ↕ feedback  ↕ feedback    │
└──────────────────────────┬───────────────────────────────────┘
                           │
┌──────────────────────────▼───────────────────────────────────┐
│                    INTELLIGENCE LAYER                          │
│                                                               │
│  ┌─────────────────┐  ┌─────────────────┐  ┌──────────────┐  │
│  │ Literature      │  │ Gap Mining      │  │ Innovation   │  │
│  │ Intelligence    │  │ Engine          │  │ Engine       │  │
│  │ (cross-doc      │→│ (pattern-based  │→│ (3-innovation │  │
│  │  reasoning)     │  │  gap detection) │  │  generator)  │  │
│  └─────────────────┘  └─────────────────┘  └──────────────┘  │
│         │                                                     │
│         ▼                                                     │
│  ┌─────────────────┐  ┌─────────────────┐                    │
│  │ Paper           │  │ Citation        │                    │
│  │ Generation      │  │ Validator       │                    │
│  │ Engine          │←│ (DOI checker)   │                    │
│  └─────────────────┘  └─────────────────┘                    │
└──────────────────────────┬───────────────────────────────────┘
                           │
┌──────────────────────────▼───────────────────────────────────┐
│                     INFRASTRUCTURE LAYER                       │
│  ┌──────────────┐  ┌──────────────┐  ┌────────────────────┐  │
│  │ PDF→Markdown │  │ Template     │  │ Pipeline State     │  │
│  │ Converter    │  │ Library      │  │ (output tracking)  │  │
│  └──────────────┘  └──────────────┘  └────────────────────┘  │
└──────────────────────────────────────────────────────────────┘
```

### 1.3 Data Flow

```
Input                          Output
─────                          ──────
[PDF files]    ──┐
                 ├──→ Document Ingestion ──→ Unified Markdown Corpus
[Markdown]     ──┘
                                              │
                                              ▼
                                   Literature Intelligence
                                              │
                            ┌─────────────────┼─────────────────┐
                            ▼                 ▼                 ▼
                     Synthesis Table    Gap Matrix      Assumption Map
                                              │
                                              ▼
                                    Innovation Engine
                                              │
                                     ┌───────┴───────┐
                                     ▼               ▼
                               Core Innovation   Aux Innovations
                                              │
                                              ▼
                              Research Direction Generator
                                              │
                                     ╔═══════╧═══════╗
                                     ║ User Selects  ║
                                     ╚═══════╤═══════╝
                                              │
                                              ▼
                                  ┌───────────────────┐
                                  │ Paper Construction│
                                  │ ┌───────────────┐ │
                                  │ │ Methods first │ │
                                  │ │ Experiments   │ │
                                  │ │ Related Work  │ │
                                  │ │ Introduction  │ │
                                  │ │ Abstract last │ │
                                  │ └───────────────┘ │
                                  └───────────────────┘
                                              │
                                              ▼
                                      SCI Manuscript Draft
```

---

## 2. Module Breakdown

### 2.1 Document Ingestion Layer

| Aspect | Detail |
|--------|--------|
| **Purpose** | Convert heterogeneous input into a unified, processable corpus |
| **Input** | PDF files, Markdown files, plain text |
| **Output** | Normalized Markdown corpus with preserved structure |
| **Key operation** | PDF → Markdown via external tool; section header detection |
| **State** | Output saved to `pipeline/02_corpus/` |

**Interface**:
```
Input:  List<File> (PDF or .md)
Output: Corpus { papers: List<ParsedPaper> }
        where ParsedPaper = { title, sections: List<Section>, equations, figures }
```

### 2.2 Literature Intelligence Layer

| Aspect | Detail |
|--------|--------|
| **Purpose** | Cross-document reasoning to extract shared patterns and conflicts |
| **Input** | Unified Markdown corpus (2+ papers) |
| **Output** | Synthesis Table + Contradiction Map + Assumption List |
| **Key dimensions** | Methods, datasets, assumptions, contradictions, weaknesses, missing links |
| **State** | Output saved to `pipeline/03_synthesis/` |

**Analysis dimensions**:

```
Methods:     Method A ← shared by Papers 1,2 → cluster analysis
Datasets:    Dataset X ← used by Papers 1,3 → benchmark standard
Assumptions: Assumption Y ← implicit in Papers 1,2,3 → potential weakness
Contradictions: Claim C1 (Paper 1) vs Claim C2 (Paper 3) → inconsistency
Weaknesses:  Missing baseline ← Paper 2 → incomplete comparison
Missing links: Intersection of Topic A and Topic B ← underexplored
```

### 2.3 Research Gap Mining Engine

| Aspect | Detail |
|--------|--------|
| **Purpose** | Systematic identification of research opportunities |
| **Input** | Synthesis Table + Contradiction Map from Layer 2 |
| **Output** | Gap Analysis Matrix (ranked by severity × impact) |
| **Categories** | Unexplored problems, weak assumptions, inconsistent results, missing components, evaluation gaps, scalability concerns |

**Gap scoring rubric**:

```
Score = Severity(H/M/L) × Impact(H/M/L) × Evidence(strength)

Severity:
  High   = blocks progress in the field
  Medium = limits applicability
  Low    = incremental improvement

Impact:
  High   = addressing it opens new research directions
  Medium = improves existing methods
  Low    = marginal contribution
```

### 2.4 Innovation Engine

| Aspect | Detail |
|--------|--------|
| **Purpose** | Generate precisely 3 innovations from identified gaps |
| **Input** | Gap Analysis Matrix |
| **Output** | 3 innovation proposals (1 core + 2 auxiliary) |
| **Constraint** | EXACTLY 3; strict hierarchy; no deviation |

**Innovation generation rules**:

```
Innovation[0] (Core): Must be structural/algorithmic
  → Linked to highest-severity gap(s)
  → Must define the primary contribution of the future paper

Innovation[1] (Aux 1): Must be mechanism-level
  → Complements core innovation
  → Improves training/inference/efficiency

Innovation[2] (Aux 2): Must be application/scenario extension
  → Broadens the impact scope
  → Demonstrates generalizability
```

### 2.5 Research Direction Generator

| Aspect | Detail |
|--------|--------|
| **Purpose** | Synthesize innovations into actionable research paths |
| **Input** | 3 innovations from Innovation Engine |
| **Output** | 2-5 candidate research directions |
| **Each direction** | Title, motivation, feasibility, expected contribution, literature links, risk assessment |

### 2.6 Paper Generation Engine

| Aspect | Detail |
|--------|--------|
| **Purpose** | Draft SCI-level manuscript following strict writing order |
| **Input** | Selected research direction + innovations |
| **Output** | Complete manuscript draft |
| **Order** | (1) Technical Roadmap → (2) Outline → (3) Methods → (4) Experiments → (5) Related Work → (6) Introduction → (7) Abstract → (8) Conclusion |

**Writing order rationale**:

```
Why Methods first?
  → Methods IS the contribution; everything else serves it.
  → Forces clarity on what exactly was done before framing it.

Why Introduction penultimate?
  → After writing Methods + Experiments, the contribution is fully understood.
  → Introduction can precisely target the gap that the method addresses.

Why Abstract last?
  → Abstract is the most condensed, high-stakes section.
  → Must summarize something that already exists, not promise something planned.
```

### 2.7 Citation Validator

| Aspect | Detail |
|--------|--------|
| **Purpose** | Prevent citation hallucination |
| **Input** | All citations in the manuscript |
| **Output** | Validated citations + flagged uncertain ones |
| **Rules** | Real DOI required; mark as `[needs verification]` if uncertain |

---

## 3. Module Interactions

### 3.1 Sequential Dependency Graph

```
Ingestion → Intelligence → Gap Mining → Innovation → Directions → Paper
    │            │              │             │            │          │
    └────Sync────┴──────Sync────┴────Sync─────┴────Sync────┘──Sync───┘
                      (Each step blocks until previous completes)
```

### 3.2 Feedback Interface

Each module accepts refinement feedback:

```
User Feedback → [Module N Output]
                     │
                     ▼
            Module N Refinement
                     │
                     ▼
            Updated Output → Proceed to Module N+1

If user rejects Module N output → module re-runs with refined parameters
```

### 3.3 Data Contracts Between Modules

| From | To | Contract |
|------|----|----------|
| Ingestion | Intelligence | `Corpus { papers: [{title, sections, metadata}] }` |
| Intelligence | Gap Mining | `SynthesisTable { methods, datasets, assumptions, contradictions, weaknesses, missingLinks }` |
| Gap Mining | Innovation | `GapMatrix [{ id, description, severity, impact, category, linkedPapers }]` |
| Innovation | Directions | `Innovations [{ type, title, description, linkedGap, justification }]` |
| Directions | Paper | `ResearchDirection { title, motivation, feasibility, contribution, risk } + Innovations` |

---

## 4. Dual Mode Design

### 4.1 Literature-Driven Mode (Bottom-Up)

```
Trigger: User provides papers (no predefined direction)

Flow:
  Papers → Ingestion → Intelligence → Gaps → Innovation → Directions → User Selects → Paper
                ↑                                                                  ↑
           Data-driven discovery                                           User-guided construction
```

### 4.2 Goal-Driven Mode (Top-Down)

```
Trigger: User provides research idea (may have 0-2 supporting papers)

Flow:
  Research Idea → Gap Mining (targeted, as mapped to idea)
                → Innovation (aligned with idea constraints)
                → Literature Mapping (what papers would support this)
                → Methodology Blueprint (what methods are needed)
                → Paper Design Blueprint → User Selects → Paper Construction
                                ↑
                     Idea-constrained generation
```

### 4.3 Mode Selection Logic

```
IF user provides ≥ 2 papers AND no explicit research direction
  → Literature-Driven Mode

IF user provides a research idea OR explicit direction
  → Goal-Driven Mode

IF user provides both papers AND direction
  → Hybrid Mode: Use papers to validate/refine the direction
```

---

## 5. Scalability Considerations

### 5.1 Paper Count Scaling

| Paper Count | Strategy | Bottleneck |
|-------------|----------|------------|
| 1-3 | Full joint analysis | Context window |
| 4-8 | Batch across papers, summarize per-pair comparisons | Context + time |
| 9+ | Cluster by topic → inter-cluster + intra-cluster analysis | Prompt design |
| 20+ | Agent-based parallel processing (one agent per cluster) | Orchestration |

### 5.2 Output Quality Scaling

| Optimization | Technique | Impact |
|--------------|-----------|--------|
| Citation accuracy | DOI cross-check at every citation point | Reduces hallucination |
| Gap specificity | Require exact paper+section references | Improves actionability |
| Innovation novelty | Compare against existing methods from Gap step | Avoids rediscovery |
| Writing consistency | Template-guided generation + structural checklist | Uniform quality |

---

## 6. Design Rationale

### 6.1 Why a Prompt-Based (Not Code-Based) Pipeline?

| Factor | Prompt-Based | Code-Based |
|--------|-------------|------------|
| Flexibility | High — prompts adapt to paper domain | Low — fixed logic |
| Maintenance | Easy — edit prompt files | Complex — update code |
| Transparency | Full visibility into decision logic | Opaque without code reading |
| **For this project** | **✅ Preferred** — domain varies per paper set | ❌ Over-engineered |

### 6.2 Why Strict Ordering?

Scientific writing follows a logic chain:

```
Gaps → Innovations → Method → Experiment → Frame → Summarize
```

If you write Abstract before Methods, it will be imprecise. If you write Introduction before knowing your innovations, it will mis-frame the contribution. The strict order enforces logical dependency.

### 6.3 Why Exactly 3 Innovations?

| Number | Problem |
|--------|---------|
| 1 | Too narrow for a full SCI paper |
| 2 | Insufficient for contribution depth |
| **3** | **✅ Goldilocks zone — core + 2 supporting contributions** |
| 4+ | Dilutes focus; reviewer criticism magnet |

---

## 7. Risk Assessment

| Risk | Probability | Impact | Mitigation |
|------|-------------|--------|------------|
| Citation hallucination | Medium | High | Mandatory DOI marking; `[needs verification]` fallback |
| Shallow gap mining | Medium | Medium | Structured gap categories + severity/impact rubric |
| Innovation duplication | Low | Medium | Cross-reference against existing methods from synthesis step |
| Mode confusion | Low | Medium | Clear user prompt at entry: "Do you have a research direction in mind?" |
| Output quality variance | Medium | Medium | Template guidance + iterative refinement loop |

---

## 8. File Map

```
literature-to-paper/
│
├── SKILL.md                          # 🎯 Entry point — Claude Code skill
├── README.md                         # 📖 Project documentation
├── LICENSE                           # ⚖️ MIT License
│
├── T/
│   ├── 1.md                          # 📄 Original system spec
│   └── 2.md                          # 📄 Extended system requirements
│
├── docs/
│   ├── system-design.md              # 📐 This document
│   ├── prompts/
│   │   ├── literature-analysis.md    # 🧠 Prompt: Literature Intelligence
│   │   ├── gap-mining.md             # 🕳️ Prompt: Gap Mining Engine
│   │   ├── innovation-engine.md      # 💡 Prompt: Innovation Engine
│   │   └── paper-generation.md       # 📝 Prompt: Paper Generation
│   └── optimization.md               # ⚡ Pipeline optimization suggestions
│
├── scripts/
│   └── init-pipeline.sh              # ⚙️ Pipeline init script
│
├── templates/
│   ├── abstract-5-sentence.md        # 📋 Abstract template
│   ├── paper-outline.md              # 📋 Outline template
│   ├── methods-flow.md               # 📋 Methods template
│   └── experiments.md                # 📋 Experiments template
│
└── examples/
    ├── literature-driven.md          # 🧪 Literature-driven example
    └── goal-driven.md                # 🧪 Goal-driven example
```

---

## 9. Quick Reference

| Layer | Module | Input | Output |
|-------|--------|-------|--------|
| 1 | Ingestion | PDF/Markdown | Unified corpus |
| 2 | Intelligence | Corpus | Synthesis Table |
| 3 | Gap Mining | Synthesis Table | Gap Matrix |
| 4 | Innovation | Gap Matrix | 3 Innovations |
| 5 | Directions | Innovations | 2-5 Directions |
| 6 | Paper | Direction + Innovations | Manuscript |

---

*End of System Design Document*
