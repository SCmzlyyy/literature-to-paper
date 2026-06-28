# 🧪 Literature-Driven Workflow Example

> This example shows the full literature-driven (bottom-up) pipeline in action.
> The user provides 3 papers; the system processes them through all 6 steps.

---

## 📥 Input

**User says**:
```
Please analyze these 3 papers in literature-driven mode and help me find research gaps.

Paper 1: "Graph Neural Networks for Molecular Property Prediction"
Paper 2: "Equivariant Graph Neural Networks for 3D Molecular Modeling"
Paper 3: "Graph Transformers for Protein-Ligand Interaction Prediction"
```

*(Papers would be provided as Markdown or PDF attachments)*

---

## 🔄 Pipeline Execution

### STEP 1 — Document Standardization

**User provides 3 PDFs** → System uses pdf-to-markdown to convert

```
Input:
  paper1.pdf → paper1.md ✓
  paper2.pdf → paper2.md ✓
  paper3.pdf → paper3.md ✓

Corpus normalized to unified Markdown format.
```

---

### STEP 2 — Cross-Paper Understanding

**Output: Synthesis Table**

| Dimension | Finding |
|-----------|---------|
| **Shared Methods** | All 3 papers use message-passing frameworks. Paper 2 uses SE(3)-equivariant convolutions. Paper 3 uses transformer-style attention over graph nodes. |
| **Shared Datasets** | QM9, ZINC, PDBbind appear across multiple papers. |
| **Shared Assumptions** | All assume molecular property prediction is best done from graph structure alone; none incorporate reaction dynamics. |
| **Contradictions** | Paper 1 claims GNNs outperform Transformers on small molecules (QM9). Paper 3 demonstrates Graph Transformers beat GNNs on protein-ligand tasks. |
| **Missing Links** | No paper addresses: (a) reaction prediction, (b) multi-step synthesis planning, (c) reaction condition optimization. |

---

### STEP 3 — Research Gap Mining

**Output: Gap Analysis Matrix**

| # | Gap | Severity | Impact | Related Papers |
|---|-----|----------|--------|---------------|
| G1 | No method predicts chemical reaction outcomes from graph structure | High | High | Paper 1, 2 |
| G2 | Existing models treat molecules as static graphs; reactions involve bond breaking/formation | High | High | Paper 1, 3 |
| G3 | Equivariance only explored for 3D structure, not for reaction transforms | Medium | High | Paper 2 |
| G4 | No benchmark for graph-based reaction prediction | Medium | Medium | All |
| G5 | Transfer learning between reaction types not studied | Medium | Medium | Paper 3 |
| G6 | Graph Transformers not applied to reaction center prediction | Low | Medium | Paper 3 |

---

### STEP 4 — Innovation Engine

**Output: 3 Innovations**

| # | Type | Innovation | Linked Gap |
|---|------|------------|------------|
| **① Core** | Algorithmic | **Reaction-Aware Graph Neural Network (RA-GNN)** — a novel message-passing framework that models bond breaking/formation as learnable graph transformations | G1, G2 |
| **② Aux 1** | Mechanism | **Equivariant Reaction Module** — SE(3)-equivariant attention over reactant-product state pairs for reaction center identification | G3 |
| **③ Aux 2** | Application | **Cross-Reaction Transfer Learning** — pre-training strategy across reaction families (substitution, addition, elimination) | G5 |

---

### STEP 5 — Research Directions

**Output: 3 Candidate Directions**

#### Direction A: Reaction-Aware GNN for Catalytic Activity
- **Motivation**: G1, G2 — No existing GNN models reaction processes
- **Feasibility**: High — builds on Paper 1 & 2; reaction datasets available (USPTO)
- **Contribution**: First GNN architecture designed for reaction modeling
- **Risk**: Reaction data needs careful preprocessing; data imbalance

#### Direction B: Equivariant Reaction Prediction
- **Motivation**: G3 — Leverage Paper 2's SE(3) framework for reaction tasks
- **Feasibility**: Medium — requires 3D reaction data (limited availability)
- **Contribution**: Extends equivariant deep learning to reaction domain
- **Risk**: 3D reaction data scarcity

#### Direction C: Unified Benchmark for Graph-Based Reaction Prediction
- **Motivation**: G4 — Standardized evaluation missing from literature
- **Feasibility**: High — can curate from existing datasets
- **Contribution**: Community resource; enables fair comparison
- **Risk**: Less novelty; primarily engineering effort

---

### STEP 6 — Paper Construction

*(After user selects Direction A)*

**Title**: "Reaction-Aware Graph Neural Networks for Catalytic Activity Prediction"

**Outline**:
1. Introduction
2. Related Work (GNNs for molecules, equivariant networks, reaction prediction)
3. Method
   - 3.1 Problem Formulation
   - 3.2 RA-GNN Architecture
   - 3.3 Equivariant Reaction Module
   - 3.4 Cross-Reaction Training Strategy
4. Experiments
   - 4.1 USPTO Dataset and Reaction Benchmarks
   - 4.2 Baselines (GCN, GAT, EGNN, Graph Transformer)
   - 4.3 Main Results
   - 4.4 Ablation Studies
   - 4.5 Reaction Type Analysis
5. Conclusion

---

## 📋 User Interaction Flow

```
System: "I've completed cross-paper synthesis. Here are 6 research gaps found.
Do you want to proceed to innovation generation?"

User: "Yes, proceed."

System: "I've generated 3 innovations. Here are the details.
Do you want to proceed to research direction generation?"

User: "Yes, show me the directions."

System: "Here are 3 candidate directions. Which one(s) would you like to pursue?"

User: "Let's go with Direction A."

System: "Starting paper construction for direction A.
First, here's the technical roadmap..."
```
