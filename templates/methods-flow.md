# Methods Section — Writing Template

> The Methods section is the **core** of the paper.
> Write it FIRST, before all other sections.

---

## Flow Structure

```
┌─────────────────────────────────────────────────────────────┐
│  3.1 Problem Formulation                                    │
│  • Formal notation                                           │
│  • Mathematical setup                                        │
│  • Task definition                                           │
└──────────────────────────┬──────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────┐
│  3.2 Architecture Overview                                  │
│  • High-level diagram (ASCII/text)                           │
│  • End-to-end data flow description                          │
│  • Design philosophy / motivation                            │
└──────────────────────────┬──────────────────────────────────┘
                           │
         ┌─────────────────┼─────────────────┐
         ▼                 ▼                  ▼
┌─────────────────┐ ┌─────────────────┐ ┌─────────────────┐
│ 3.3 Module A    │ │ 3.4 Module B    │ │ 3.5 Module C    │
│ • Purpose       │→│ • Purpose       │→│ • Purpose       │
│ • Design        │ │ • Design        │ │ • Design        │
│ • Equation(s)   │ │ • Equation(s)   │ │ • Equation(s)   │
│ • Algorithm     │ │ • (optionally)  │ │ • (optionally)  │
└─────────────────┘ └─────────────────┘ └─────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────┐
│  3.6 Training Objective / Loss Function                     │
│  • Primary loss                                              │
│  • Auxiliary losses (if any)                                 │
│  • Regularization terms                                      │
└──────────────────────────┬──────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────┐
│  3.7 Implementation Details                                 │
│  • Hyperparameters                                           │
│  • Training configuration                                    │
│  • Framework / hardware                                      │
└─────────────────────────────────────────────────────────────┘
```

---

## Section Templates

### 3.1 Problem Formulation

**Structure**:
1. **Notation** — define all symbols used throughout the paper
2. **Setup** — formal definition of the problem
3. **Goal** — what the method aims to optimize or achieve

**Example**:
```
Let G = (V, E, X) denote a graph with node set V, edge set E,
and node features X ∈ ℝ^{|V|×d}. The task is to learn a mapping
f: G → ℝ^k that predicts k target properties.

We define the adjacency matrix A ∈ {0,1}^{|V|×|V|} where A_{ij}=1
if edge (i,j) ∈ E. Each node i is associated with a feature
vector x_i ∈ ℝ^d.
```

**Equation block placeholder**:
```latex
\begin{equation}
\mathcal{L}_{\text{total}} = \mathcal{L}_{\text{primary}} + \lambda \mathcal{L}_{\text{reg}}
\end{equation}
```

### 3.2 Architecture Overview

**Pattern**:
```
[Architecture Name] consists of three main components:

1. [Component A]: [1-sentence purpose]
2. [Component B]: [1-sentence purpose]  
3. [Component C]: [1-sentence purpose]

The overall forward pass proceeds as:
Input x → [Component A] → hidden h_a → [Component B] → 
hidden h_b → [Component C] → output y
```

**ASCII diagram** (use if needed):
```
Input
  │
  ▼
┌─────────────┐
│ Component A │
└──────┬──────┘
       │ h_a
       ▼
┌─────────────┐
│ Component B │
└──────┬──────┘
       │ h_b
       ▼
┌─────────────┐
│ Component C │
└──────┬──────┘
       │ y
       ▼
     Output
```

### 3.3-3.5 Module Descriptions

Each module follows the same template:

```
#### [Module Name]

**Purpose**: [What does this module do? 1-2 sentences]

**Design Rationale**: [Why was it designed this way?]

**Operation**:
1. Step 1: [description]
2. Step 2: [description]
3. Step 3: [description]

**Equation**:
h^{(l+1)} = σ( W h^{(l)} + b )

**Algorithm** (if applicable):
    1: Input: X
    2: Compute attention scores: α = softmax(QK^T/√d)
    3: Aggregate: h = αV
    4: Output: h
```

### 3.6 Training Objective

```
The total training objective is a weighted combination:

L_total = L_primary + λ_1 L_aux1 + λ_2 L_aux2

Where:
- L_primary = [description, e.g. cross-entropy loss]
- L_aux1 = [description, e.g. contrastive loss]  
- λ_1, λ_2 are balancing hyperparameters
```

### 3.7 Implementation Details

| Parameter | Value |
|-----------|-------|
| Framework | PyTorch 2.x / TensorFlow |
| Optimizer | Adam / SGD with momentum |
| Learning rate | 1e-4 |
| Batch size | 32 |
| Training epochs | 100 |
| Hardware | NVIDIA A100 (80GB) |
| Runtime | ~2 hours |

---

## Writing Rules

1. **Be precise** — use specific numbers, not "a large number"
2. **Be complete** — enough detail for reproduction
3. **Be self-contained** — reader should understand without looking at other papers
4. **Use consistent notation** — same symbol = same meaning throughout
5. **Write FIRST** — the method section defines the paper's technical contribution

---

## Checklist

- [ ] Problem formally defined with notation
- [ ] Architecture overview with flow description
- [ ] Each module has: purpose, design rationale, operation
- [ ] Training objective / loss function specified
- [ ] Implementation details complete (framework, hyperparameters, hardware)
- [ ] All equations use consistent notation
- [ ] Enough detail for reproducibility
