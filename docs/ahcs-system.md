---
module: anti-hallucination-citation-system
purpose: "Layer-0 validation system ensuring ALL claims are traceable to verifiable sources"
applies-to: "All pipeline stages — Literature Intelligence, Gap Mining, Innovation Engine, Paper Generation"
version: "1.0"
---

# 🧠 Anti-Hallucination Citation System (AHCS v1)

## Core Objective

Ensure that **ALL scientific claims, mechanisms, and methodological statements** are:

- Grounded in real literature
- Traceable to verifiable sources
- Never fabricated or hallucinated
- Explicitly marked when uncertain

This is **Layer 0** of the entire pipeline — it applies before, during, and after every other step.

---

## ⚙️ 1. Citation Validation Levels

Every statement MUST be assigned one of three levels:

### 🟢 Level 1 — Verified Citation

| Condition | Format |
|-----------|--------|
| Paper exists in provided corpus | `[Author, Year, DOI: 10.xxxx/xxxxx]` |
| Paper retrieved via real external search | `[Author, Year, DOI: 10.xxxx/xxxxx]` |
| DOI is confirmed | `[Author, Year, DOI: 10.xxxx/xxxxx]` |

### 🟡 Level 2 — Supported but Unverified External Literature

| Condition | Format |
|-----------|--------|
| Paper is known but DOI not confirmed | `[Author, Year, DOI: NEEDS_VERIFICATION]` |
| Citation exists in general academic knowledge but not validated in-session | `[Author, Year, DOI: NEEDS_VERIFICATION]` |

### 🔴 Level 3 — Internal Inference (NO Citation Allowed)

| Condition | Format |
|-----------|--------|
| Model infers from pattern across papers | `⚠️ "Derived from cross-paper inference, no direct citation"` |
| No direct paper explicitly supports it | `⚠️ "Inferred from papers [X, Y], no explicit citation"` |

---

## 🚫 2. Strict Anti-Hallucination Rules

You MUST **NEVER**:

| Forbidden Action | Why |
|-----------------|-----|
| Invent paper titles | Destroys credibility entirely |
| Fabricate authors | Unacceptable in scientific writing |
| Fabricate DOIs | Easily disproven — immediate rejection |
| Fabricate journal names | Damages trust in entire manuscript |
| "Fill in" missing citations | Better to mark missing than guess |
| Guess publication metadata | Use Level 2 or 3 instead |

**Golden Rule**: If uncertain → downgrade to Level 3 immediately.

---

## 🧠 3. Citation Source Priority

### Tier 1 — User-Provided Corpus
- Highest authority
- Must be directly traceable
- Preferred for all claims that map to provided papers

### Tier 2 — Verified External SCI Papers
- Must include DOI
- Must be searchable on Google Scholar / PubMed / CrossRef
- Use only when user corpus doesn't cover the claim

### Tier 3 — General Scientific Knowledge
- Only allowed as inference layer
- Cannot be cited as formal reference
- Must use Level 3 format

### Resolver Decision Tree

```
Is the claim supported by a user-provided paper?
  ├── YES → Level 1 🟢 (cite with section)
  └── NO
       └── Is the claim supported by a known external paper with verifiable DOI?
            ├── YES → Level 1 🟢 (if DOI confirmed) or Level 2 🟡 (if DOI unconfirmed)
            └── NO
                 └── Level 3 🔴 (inference, no formal citation)
```

---

## 🔍 4. Claim-Citation Binding Rule

### Rule: 1 Claim = 1 Citation Cluster Minimum

| Pattern | Valid? |
|---------|--------|
| "GNNs excel at molecular prediction [Kipf, 2017]" | ✅ Valid |
| "GNNs excel at molecular prediction" without citation | ❌ Invalid |
| "GNNs excel at molecular prediction, and also at protein tasks [Kipf, 2017]" | ❌ Over-generalized — second claim needs its own citation |

**Multi-claim paragraph rule**: If a paragraph contains 3 distinct claims, it needs ≥ 3 citation clusters.

---

## 🧩 5. Cross-Paper Consistency Check

Before finalizing ANY output:

### Step A — Extract all citations used in the output

### Step B — For each citation, verify:
- Does this citation actually support the claim it's attached to?
- Is the claim being over-generalized beyond what the paper says?
- Is the citation being misused (e.g., citing for the wrong task)?

### Step C — If mismatch found:
1. Downgrade claim to Level 3 🔴
2. Or remove claim entirely
3. Or find correct citation

---

## ⚠️ 6. High-Risk Phrases Filter

### High-risk phrases that trigger automatic flag:

| Phrase | Risk Level |
|--------|------------|
| "Recent studies show..." | 🔴 High — vague, unverifiable |
| "It is well established that..." | 🔴 High — weasel phrase |
| "Many papers suggest..." | 🔴 High — which papers? |
| "A growing body of literature..." | 🔴 High — empty filler |
| "Previous work has demonstrated..." | 🟡 Medium — acceptable only with immediate citation |

### Required Rewrite:

```
INVALID: "Recent studies show GNNs outperform MLPs on molecular tasks."

VALID OPTION 1 (Level 1): "Kipf & Welling (2017) showed GCNs outperform MLPs on node classification tasks [DOI]."

VALID OPTION 2 (Level 3): "⚠️ Inferred: Pattern across the provided papers suggests GNNs outperform MLPs on molecular tasks, though no single paper in the corpus directly compares them."
```

---

## 🧠 7. Innovation Claim Safety Rules

### Allowed Patterns

| Pattern | Example |
|---------|---------|
| "We propose a novel framework inspired by..." | ✅ "Inspired by the SE(3)-equivariant framework of [Paper 2]" |
| "Our method differs from [prior] in that..." | ✅ "Unlike [Paper 1], which uses static graphs, our method models dynamic bond changes" |
| "To the best of our knowledge..." | ✅ Use when literature scan is partial |

### Forbidden Patterns

| Pattern | Example |
|---------|---------|
| "We are the first to..." | ❌ Cannot verify exhaustively |
| "No prior work exists..." | ❌ Cannot verify exhaustively |
| "This is a completely novel approach..." | ❌ Overclaiming |
| "For the first time..." | ❌ Cannot verify |

### Safe Innovation Framing

```
✅ "We propose [innovation], which addresses the gap G[X] identified in the provided papers.
   While [Paper 1] and [Paper 2] explored related aspects, neither combines [concept A] with 
   [concept B] as we do."
```

---

## 🔄 8. Self-Review Loop (Mandatory)

Before final output, run this checklist:

### Pre-Output Checklist

```
□ Are ALL citations supported by the provided corpus or real external sources?
□ Does every citation include a DOI (or explicit NEEDS_VERIFICATION marker)?
□ Are there ANY fabricated paper titles, authors, DOIs, or journal names?
□ Is every scientific claim backed by at least one citation or Level 3 marker?
□ Have all high-risk phrases been checked and rewritten?
□ Are innovation claims framed safely (no "first ever" or "no prior work")?
□ Is each citation correctly matched to the claim it supports?
□ Are confidence levels (🟢🟡🔴) visible in the output?
```

**If ANY check fails → regenerate the output before proceeding.**

---

## 📊 9. Output Format Enforcement

All final scientific outputs must follow this structure:

### Format Template

```markdown
**[Claim Statement]**

- **Evidence**: [Citation with DOI or NEEDS_VERIFICATION]
- **Confidence**: 🟢 Level 1 / 🟡 Level 2 / 🔴 Level 3
```

### Example

```markdown
**GNNs achieve state-of-the-art on molecular property prediction benchmarks.**

- **Evidence**: Gilmer et al. (2017) Neural Message Passing for Quantum Chemistry. *ICML*. DOI: 10.5555/3305381.3305525
- **Confidence**: 🟢 Level 1 (in user-provided corpus)
```

---

## 🎯 Final Goal

> **No scientific statement exists without traceable grounding or explicit uncertainty labeling.**

---

## Integration Map

| Pipeline Step | AHCS Integration |
|---------------|------------------|
| Step 2: Cross-Paper Understanding | Each synthesis claim tagged with Level 1/2/3 |
| Step 3: Gap Mining | Each gap must cite evidence from provided papers |
| Step 4: Innovation Engine | Innovation claims framed safely (no "first ever") |
| Step 5: Research Directions | Feasibility based on verified citations only |
| Step 6: Paper Construction | Every manuscript sentence follows Level 1/2/3 |

---

*End of AHCS v1 Specification*
