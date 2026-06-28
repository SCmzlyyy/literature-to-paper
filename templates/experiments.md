# Experiments Section — Writing Template

> The Experiments section validates your claims.
> Design experiments that test each innovation claim from the Innovation Engine.

---

## Structure Overview

```
4.1 Datasets
4.2 Baselines
4.3 Evaluation Metrics
4.4 Main Results (Table 1)       ← Tests core innovation claim
4.5 Ablation Studies              ← Tests auxiliary innovation claims
4.6 Analysis / Qualitative        ← Provides deeper understanding
4.7 Limitations (optional)        ← Honest assessment
```

---

## 4.1 Datasets

**Template**:

| Dataset | # Samples | Task | Metric | Domain | Source |
|---------|-----------|------|--------|--------|--------|
| [Name] | [N] | [classification] | [Accuracy] | [Domain] | [DOI/URL] |
| [Name] | [N] | [regression] | [RMSE] | [Domain] | [DOI/URL] |

**Justification**: For each dataset, explain why it was chosen:
- "We select [Dataset A] because it is the standard benchmark for [task X], enabling direct comparison with prior work."
- "We include [Dataset B] to test generalization to [domain/scale]."

---

## 4.2 Baselines

**Template**:

| Baseline | Category | Description | Why Selected |
|----------|----------|-------------|--------------|
| [Baseline A] | [SOTA / classical] | [brief] | [strongest competitor] |
| [Baseline B] | [ablation variant] | [brief] | [isolates effect of component] |

**Rules**:
- Minimum 3 baselines (including at least 2 recent SOTA methods)
- Include both classical and modern approaches when applicable
- Include at least one baseline specifically designed to test a key competitor claim

---

## 4.3 Evaluation Metrics

**Template** for each metric:

```
**[Metric Name]** — [Mathematical definition]
- **Range**: [min, max or unbounded]
- **Direction**: Higher/Lower is better
- **Justification**: [Why this metric is appropriate for this task]
```

Example:
```
**Pearson Correlation Coefficient (Rp)** — 
Rp = cov(y_true, y_pred) / (σ(y_true) · σ(y_pred))
- Range: [-1, 1]
- Direction: Higher is better
- Justification: Measures linear correlation between predicted 
  and experimental binding affinities, the standard metric in drug discovery.
```

---

## 4.4 Main Results

**Table 1 Template**:

| Method | [Dataset A] | [Dataset B] | Avg Rank |
|--------|-------------|-------------|----------|
| [Baseline 1] | 0.XX ± 0.XX | 0.XX ± 0.XX | X |
| [Baseline 2] | 0.XX ± 0.XX | 0.XX ± 0.XX | X |
| [Baseline 3] | 0.XX ± 0.XX | 0.XX ± 0.XX | X |
| **Ours** | **0.XX ± 0.XX** | **0.XX ± 0.XX** | **X** |

**Annotation rules**:
- **Bold** the best result in each column
- Underline the second-best
- Include standard deviation or confidence intervals
- Flag statistical significance (*p < 0.05, **p < 0.01)

**Key observations** (to write after table):
1. "Our method outperforms all baselines on [Dataset A] by [X]%..."
2. "On [Dataset B], our method achieves competitive results..."
3. "The gap is largest on [condition], suggesting our approach is particularly effective when..."

---

## 4.5 Ablation Studies

**Purpose**: Test each innovation claim from Step 4.

**Template**:

| Variant | Change from Full Model | [Metric 1] | [Metric 2] | Insight |
|---------|------------------------|------------|-------------|---------|
| Full Model | — | Best | Best | — |
| w/o [A] | Remove [component for innovation 1] | | | Tests core innovation |
| w/o [B] | Remove [component for innovation 2] | | | Tests aux innovation 1 |
| w/o [C] | Remove [component for innovation 3] | | | Tests aux innovation 2 |
| Replace [A] with [X] | Substitute simpler version | | | Tests design choice |

**For each variant, expect to write**:
- "Removing [Component A] decreases performance by X%, confirming its contribution..."
- "The ablation of [Component B] has a Y% drop only on [specific condition], suggesting it is most important when..."

---

## 4.6 Analysis / Qualitative Results

Choose 2-3 from:

| Analysis Type | Purpose | Visualization |
|---------------|---------|---------------|
| **Convergence curves** | Show training behavior | Loss vs. epochs |
| **Parameter sensitivity** | Show robustness | Performance vs. hyperparameter |
| **Visualization** | Build intuition | t-SNE/UMAP, attention maps |
| **Case studies** | Concrete examples | Best/worst predictions |
| **Error analysis** | Understand failures | Error distribution |
| **Scalability** | Show efficiency | Runtime vs. input size |
| **Generalization** | Show cross-domain ability | Performance on unseen domains |

---

## 4.7 Limitations (Optional, can go in Conclusion)

- Honest assessment of 1-3 limitations
- Each limitation should include a mitigation strategy or future work direction

---

## Experiment Design Checklist

- [ ] Main results directly test the core innovation claim
- [ ] Ablation experiments cover all auxiliary innovations
- [ ] At least 3 baselines including SOTA
- [ ] Multiple datasets (2+) for generalizability
- [ ] Standard deviation / confidence intervals reported
- [ ] Statistical significance testing
- [ ] Hyperparameter choices justified (not just "we used default values")
- [ ] Reproducibility details provided (seed, framework version, hardware)
- [ ] Each claim in the paper is supported by an experiment
