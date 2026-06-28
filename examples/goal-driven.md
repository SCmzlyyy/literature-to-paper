# 🧪 Goal-Driven Workflow Example

> This example shows the goal-driven (top-down) pipeline in action.
> The user has a research idea and wants the system to design a paper blueprint.

---

## 📥 Input

**User says**:
```
I want to design a new method for few-shot molecular property prediction.
My idea is to leverage pre-trained GNNs with a meta-learning framework.

Can you help me design the paper methodology and find what supporting
literature patterns I'd need?
```

---

## 🔄 Pipeline Execution

### STEP 1 — Document Standardization

*(User may optionally provide supporting papers; if none, system works with general knowledge)*

→ **Mode**: Goal-driven, minimal input papers
→ System identifies that no specific papers are provided, will work in top-down mode

---

### STEP 2 — Cross-Paper Understanding (Goal-Driven)

System analyzes the proposed research idea and maps it to existing literature patterns:

| Dimension | Mapping |
|-----------|---------|
| **Core methodology** | Few-shot learning + GNNs + pre-training |
| **Existing paradigms** | Meta-learning (MAML, Reptile), contrastive pre-training (GraphCL, InfoGraph), few-shot fine-tuning |
| **Key challenges** | Task distribution shift, limited support sets, overfitting in low-data regimes |
| **Evaluation needs** | Benchmarks: MoleculeNet, Tox21, SIDER; Few-shot splits needed |
| **Domain constraints** | Molecular data is structurally diverse; one model may not fit all tasks |

---

### STEP 3 — Research Gap Mining

**Output: Gap Analysis for the Proposed Direction**

| # | Gap | Severity | Impact |
|---|-----|----------|--------|
| G1 | Existing few-shot methods treat all molecular tasks equally — no task-adaptive mechanism | High | High |
| G2 | Pre-training objectives (e.g., contrastive) are not aligned with few-shot downstream tasks | High | High |
| G3 | Current benchmarks lack standardized few-shot molecular splits | Medium | Medium |
| G4 | Cross-domain transfer (e.g., from small molecules to proteins) not explored in few-shot setting | Medium | Medium |
| G5 | No theoretical understanding of when meta-learning helps vs hurts for molecular data | Medium | Medium |

---

### STEP 4 — Innovation Engine

**Output: 3 Innovations**

| # | Type | Innovation | Linked Gap |
|---|------|------------|------------|
| **① Core** | Algorithmic | **Task-Adaptive Meta-GNN (TAM-GNN)** — a meta-learning framework with a task-aware adaptation module that learns to modulate GNN parameters based on task characteristics | G1 |
| **② Aux 1** | Mechanism | **Aligned Pre-training Objective** — a novel contrastive+supervised hybrid pre-training strategy that minimizes the gap between pre-training and fine-tuning distributions | G2 |
| **③ Aux 2** | Application | **Cross-Domain Few-Shot Transfer** — extend TAM-GNN from small molecules to protein interaction prediction without re-training | G4 |

---

### STEP 5 — Research Direction Generation

Since the user already has a direction, the system validates and refines it.

**Output: Refined Research Blueprint**

#### Refined Direction: TAM-GNN for Few-Shot Molecular Property Prediction

| Element | Detail |
|---------|--------|
| **Motivation** | Current few-shot GNN methods are task-agnostic; TAM-GNN adapts per task |
| **Methodology** | 
| *Component 1* | Task encoder that embeds task characteristics from support set |
| *Component 2* | Hypernetwork that generates modulation parameters |
| *Component 3* | Base GNN backbone (pre-trained) |
| **Datasets needed** | MoleculeNet (Tox21, SIDER, MUV, HIV) with few-shot splits |
| **Baselines** | MAML+GNN, ProtoNet+GNN, fine-tuned GNN, contrastive pre-training |
| **Evaluation** | N-way K-shot classification accuracy, AUC-ROC |

**Required literature support needed**:
- Few-shot learning theory (Chen et al., 2019)
- GNN pre-training (Hu et al., 2020 — GPT-GNN; You et al., 2020 — GraphCL)
- Meta-learning for graphs (Zhou et al., 2021 — Meta-GNN)
- Molecular property prediction benchmarks (Wu et al., 2018 — MoleculeNet)

---

### STEP 6 — Paper Construction

**Title**: "Task-Adaptive Meta-Learning for Few-Shot Molecular Property Prediction"

**Outline**:
1. Introduction
2. Related Work (few-shot learning, GNN pre-training, molecular property prediction)
3. Method
   - 3.1 Problem Formulation (N-way K-shot setting)
   - 3.2 TAM-GNN Architecture
   - 3.3 Task Encoder Design
   - 3.4 Hypernetwork Modulation
   - 3.5 Aligned Pre-training Objective
   - 3.6 Training Procedure
4. Experiments
   - 4.1 Datasets and Few-Shot Splits
   - 4.2 Baselines and Implementation
   - 4.3 Main Results (Table 1)
   - 4.4 Ablation Studies
   - 4.5 Cross-Domain Transfer Results
   - 4.6 Analysis: When Does Task-Adaptation Help?
5. Conclusion

---

## 📋 User Interaction Flow

```
User: "I want to design a method for few-shot molecular property 
prediction using pre-trained GNNs and meta-learning."

System: "I've analyzed this direction. Here's the research blueprint:
- 5 research gaps identified for this direction
- 3 innovations proposed
Refined methodology and paper structure ready.
Shall I proceed to paper construction?"

User: "Yes, let's build the paper outline first."

System: "Here's the full paper outline with section annotations.
Which section should we draft first?"

User: "Start with the Methods section."

System: "Writing the Methods section now..."
```
