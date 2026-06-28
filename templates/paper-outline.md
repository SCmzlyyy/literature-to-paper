# Paper Outline Template

> Outline template for SCI manuscript structure.
> Fill in each section with 2-5 bullet points describing paragraph-level content.

---

## Title

**Working Title**: [Concise, descriptive title capturing core contribution]

**Alternative Titles**:
- [Alt title 1]
- [Alt title 2]

---

## Abstract (5 sentences — write LAST)

- S1 (Background): 
- S2 (Problem): 
- S3 (Method): 
- S4 (Result):
- S5 (Conclusion):

---

## 1. Introduction (~4 paragraphs)

| Paragraph | Content | Length |
|-----------|---------|--------|
| P1 | Field overview, importance, broad context | 5-6 sentences |
| P2 | Existing approaches, their strengths | 5-6 sentences |
| P3 | Remaining limitations / research gap | 4-5 sentences |
| P4 | Our contribution (list innovations), paper structure | 4-5 sentences |

**Key citations needed**:
- [Citation 1] — field context
- [Citation 2-3] — existing approaches
- [Citation 4-5] — limitations

---

## 2. Related Work (~3 paragraphs)

| Paragraph | Content |
|-----------|---------|
| P1 | [Category A] approaches — summary and limitations |
| P2 | [Category B] approaches — summary and limitations |
| P3 | [Category C] approaches — summary and limitations |
| P4 or side note | Position of our work vs all categories |

**Comparison table**:

| Work | Method | Key Feature | Limitation | Our Advantage |
|------|--------|-------------|------------|---------------|
| [Ref 1] | | | | |
| [Ref 2] | | | | |
| [Ref 3] | | | | |
| **Ours** | | | — | |

---

## 3. Method (CORE SECTION — write FIRST)

### 3.1 Problem Formulation

- Formal definition
- Notation table
- Assumptions

### 3.2 Architecture Overview

- [Text description of overall architecture]
- [Data flow: input → module 1 → ... → output]

### 3.3 [Module 1 Name]

- Purpose:
- Design rationale:
- Key equations / algorithm:
- Pseudocode (if needed):

### 3.4 [Module 2 Name]

- Purpose:
- Design rationale:
- Key equations / algorithm:

### 3.5 [Module 3 Name or Training Objective]

- Loss function:
- Optimization details:
- Regularization:

### 3.6 Implementation Details

- Framework / libraries:
- Hyperparameters:
- Training configuration:
- Hardware:

**Equations needed**: [list LaTeX equations to include]

---

## 4. Experiments

### 4.1 Datasets

| Dataset | Size | Task | Metric | Key Property |
|---------|------|------|--------|--------------|
| [Dataset 1] | | | | |
| [Dataset 2] | | | | |

### 4.2 Baselines

| Baseline | Category | Why chosen |
|----------|----------|------------|
| [Baseline 1] | | |
| [Baseline 2] | | |

### 4.3 Evaluation Metrics

- [Metric 1]: Definition, justification
- [Metric 2]: Definition, justification

### 4.4 Main Results (Table 1)

| Method | Dataset 1 | Dataset 2 | ... |
|--------|-----------|-----------|-----|
| [Baseline 1] | | | |
| [Baseline 2] | | | |
| **Ours** | | | |

### 4.5 Ablation Studies

| Variant | Change from Full Model | Performance | Insight |
|---------|------------------------|-------------|---------|
| w/o [Component A] | Remove A | | |
| w/o [Component B] | Replace B | | |
| w/ [Variant X] | | | |

### 4.6 Analysis / Qualitative Results

- Visualization:
- Case study:
- Parameter sensitivity:

---

## 5. Conclusion

- **Summary** of contributions (2-3 sentences)
- **Limitations** (2-3 honest limitations)
- **Future Work** (2-3 concrete next steps)

---

## References

1. [Author et al., Year] Title. *Venue*. DOI: [10.xxxx/xxxxx]
2. ...
