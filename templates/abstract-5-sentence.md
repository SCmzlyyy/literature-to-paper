# Abstract Template (5-Sentence Format)

> Use this template for the Abstract section of SCI papers.
> The Abstract must be written LAST, after all other sections are complete.

---

## Sentence 1: Background

**Pattern**: [Field/domain] is critical for [broad application] because [key property].

```
For example: "Graph neural networks (GNNs) have become the de facto standard
for molecular property prediction due to their ability to model relational
structure in molecular graphs."
```

## Sentence 2: Problem

**Pattern**: However, [current limitation] remains a challenge because [specific reason], limiting [key capability].

```
For example: "However, existing GNN architectures struggle to capture
long-range dependencies in macromolecular structures, limiting their
effectiveness for protein-ligand binding affinity prediction."
```

## Sentence 3: Method

**Pattern**: In this paper, we propose [method name], a [method type] that [key technique] to address [specific problem].

```
For example: "In this paper, we propose Hierarchical Graph Transformer (HGT),
a multi-scale architecture that combines local message passing with global
attention to model interactions across all scales of molecular structure."
```

## Sentence 4: Result Expectation

**Pattern**: On [dataset/benchmark], our method achieves [metric improvement] compared to [baseline], demonstrating [specific advantage].

```
For example: "On the PDBbind benchmark, HGT achieves 8.3% improvement in
binding affinity prediction (Rp = 0.89) over state-of-the-art GNN baselines,
with particular gains in large protein complexes."
```

## Sentence 5: Conclusion

**Pattern**: These results suggest that [broader implication], offering a [contribution type] for [field/community].

```
For example: "These results suggest that multi-scale architectural design is
crucial for biomolecular modeling, offering a new paradigm for structure-aware
deep learning in drug discovery."
```

---

## Quick Reference

```
[1] [Field context] ...
[2] However, [limitation] ...
[3] We propose [method] ...
[4] Experiments show [result] ...
[5] This suggests [implication] ...
```

## Rules

| # | Element | Do | Don't |
|---|---------|----|-------|
| 1 | Background | Be specific about sub-field | Don't be too generic |
| 2 | Problem | Cite the precise gap | Don't list many problems |
| 3 | Method | Name your method | Don't give full architecture details |
| 4 | Result | Give concrete numbers | Don't use vague "better" terms |
| 5 | Conclusion | State broader meaning | Don't repeat results |
