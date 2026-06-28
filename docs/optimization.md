# ⚡ Pipeline Optimization Suggestions

> Systematic analysis of optimization opportunities for the Literature-to-Paper pipeline.
> Focus: reduce hallucination, improve reasoning depth, enhance output quality.

---

> **⚠️ AHCS Integration**: The Anti-Hallucination Citation System (AHCS v1) — defined in [docs/ahcs-system.md](ahcs-system.md) — provides the **foundational Layer 0** for all hallucination reduction. This optimization section complements AHCS with additional strategies. Always reference AHCS first.

## 1. Hallucination Reduction

### 1.1 Citation Hallucination

| Problem | AI models often invent plausible-sounding but fake references |
|---------|---------------------------------------------------------------|
| **Risk** | High — a single hallucinated citation destroys paper credibility |

**Optimizations**:

| # | Strategy | Implementation | Impact |
|---|----------|---------------|--------|
| 1 | **DOI gate** | Require DOI for every citation; mark without one as `[needs verification]` | 🟢 High |
| 2 | **Two-pass citation** | First pass: generate citation list. Second pass: re-verify each against known sources | 🟢 High |
| 3 | **Source anchoring** | Prefer citations from the provided literature (verified); only add external citations with explicit DOI | 🟢 Medium |
| 4 | **Confidence labeling** | Tag each citation: `[confirmed]` / `[from literature]` / `[needs verification]` / `[suggested]` | 🟡 Medium |
| 5 | **Down-ranking uncertainty** | Prompt: "If you are <90% sure a citation exists, mark as needs verification" | 🟡 Medium |

**Prompt addition**:
```
CITATION RULE: Every reference must include a DOI.
If you are uncertain about a reference's existence, format it as:
  [Author, Year] Title. *Venue*. [needs verification: suggested DOI 10.xxxx/xxxxx]
```

### 1.2 Quantitative Hallucination

| Problem | Models fabricate performance numbers, dataset sizes, or experimental outcomes |
|---------|-------------------------------------------------------------------------------|

**Optimizations**:

| # | Strategy | Implementation |
|---|----------|---------------|
| 1 | **Range reporting** | "Report expected performance range, not exact numbers" |
| 2 | **Comparison anchoring** | "Compare relative to baselines from the provided papers, not invented baselines" |
| 3 | **Uncertainty markers** | Add `[estimated]` tag for any number not from provided papers |
| 4 | **Result abstention** | "If result data is not in the provided papers, write 'To be determined by experiments' instead of inventing" |

---

## 2. Cross-Paper Reasoning Depth

### 2.1 Current Limitations

- Sequential processing may lose cross-references between distant sections
- Single-pass synthesis may miss subtle contradictions
- Assumption extraction is shallow without explicit prompting

### 2.2 Optimizations

| # | Strategy | Implementation | Impact |
|---|----------|---------------|--------|
| 1 | **Structured comparison matrix** | Require explicit comparison: Paper 1 vs Paper 2 on each dimension | 🟢 High |
| 2 | **Contradiction forcing** | Prompt: "Explicitly state whether Papers 1 and 2 agree or disagree on each claim" | 🟢 High |
| 3 | **Assumption decomposition** | For each claimed result, ask: "What must be true for this result to hold?" | 🟢 High |
| 4 | **Chained reasoning** | "Method of Paper 1 + Data of Paper 2 → what experiment is missing?" | 🟡 Medium |
| 5 | **Multi-pass refinement** | Round 1: identify patterns. Round 2: verify each pattern against each paper | 🟡 Medium |

**Prompt addition**:
```
For each dimension (methods, datasets, assumptions, contradictions):
1. List what each paper individually says
2. Compare them pairwise
3. Then synthesize across all papers
```

---

## 3. Novelty Detection

### 3.1 Current Limitations

- Innovation engine may propose things that already exist in the provided literature
- May mistake "different paper" for "novel idea"
- Insufficient cross-checking against existing work

### 3.2 Optimizations

| # | Strategy | Implementation | Impact |
|---|----------|---------------|--------|
| 1 | **Novelty cross-check** | For each proposed innovation, explicitly check each paper: "Does Paper X already do this?" | 🟢 High |
| 2 | **Gap-innovation alignment** | Each innovation must cite: "Gap G[X] identified in Step 3 → this innovation fills it" | 🟢 High |
| 3 | **Differentiation statement** | Each innovation must include: "Unlike [Paper X] which [approach], our innovation [difference]" | 🟢 High |
| 4 | **Confidence scoring** | Self-assess: "This innovation is [High/Medium/Low] novelty because..." | 🟡 Medium |

**Prompt addition**:
```
BEFORE finalizing each innovation:
1. Search the provided papers: does any paper already propose this?
2. If yes → discard or redesign (it's not novel)
3. If no → include a "Differentiation from existing work" statement
```

---

## 4. SCI-Level Writing Consistency

### 4.1 Current Limitations

- Tone may vary between sections
- Technical depth may be inconsistent
- Writing order violations (Abstract written too early)

### 4.2 Optimizations

| # | Strategy | Implementation | Impact |
|---|----------|---------------|--------|
| 1 | **Writing order enforcement** | Prompt explicitly prohibits skipping sections; require explicit confirmation at each stage | 🟢 High |
| 2 | **Technical depth metric** | Target: Methods section ≥ 50% of total paper content | 🟡 Medium |
| 3 | **Equation density check** | Target: Methods section includes ≥ 3 numbered equations | 🟡 Medium |
| 4 | **SCI vocabulary guide** | Use field-appropriate terminology; avoid informal phrases | 🟡 Medium |
| 5 | **Consistency pass** | After all sections written: pass to check notation, tone, terminology consistency | 🟢 High |

**Prompt addition**:
```
WRITING ORDER ENFORCEMENT:
I MUST write sections in this order:
1. Technical Roadmap
2. Paper Outline
3. Methods section
4. Experiments section
5. Related Work section
6. Introduction section
7. Abstract section
8. Conclusion section

I MUST NOT skip ahead. If asked to write Abstract before Methods, I refuse.
```

---

## 5. Structured Output Guarantee

### 5.1 Current Limitations

- Free-form outputs may lack required fields
- Output structure varies across runs
- Templates may be partially followed

### 5.2 Optimizations

| # | Strategy | Implementation |
|---|----------|---------------|
| 1 | **Exact template enforcement** | "Use the EXACT markdown structure from the template — do not modify headings or field names" |
| 2 | **Field-by-field generation** | For tables: generate row by row, requiring each field before proceeding |
| 3 | **Output validation** | After each module output, check: "Are all required fields present?" |
| 4 | **Missing field protocol** | "If a field cannot be filled (e.g., unknown DOI), write `[missing: reason]` — do not fabricate" |

---

## 6. Mode Handling Optimization

### 6.1 Literature-Driven Mode

| Optimization | Benefit |
|-------------|---------|
| Lower threshold: can work with 1 paper (partial synthesis) | Increases usability |
| Clustering: if >5 papers, group by topic before synthesis | Handles large batches |
| Confidence interface: report how many papers support each finding | Improves trust |

### 6.2 Goal-Driven Mode

| Optimization | Benefit |
|-------------|---------|
| Idea formalization: if user gives vague idea, ask 2 clarifying questions first | Prevents wasted generation |
| Literature gap mapping: map idea to known/unknown areas | Guides realistic scope |
| Feasibility gate: before generating full blueprint, check if idea is feasible with available resources | Prevents impractical designs |

---

## 7. User Experience Optimization

### 7.1 Interaction Flow

| Stage | Current | Optimized |
|-------|---------|-----------|
| Entry | System starts immediately | Ask mode question + expected paper count |
| Progress | Section generated silently | Show stage indicator: `[Step 2/6: Gap Mining]` |
| Output | All at once | Chunked: confirm per stage before proceeding |
| Feedback | Generic "any feedback?" | Targeted: "Would you like to refine the gap ranking? Add/remove any innovation?" |
| Iteration | User must re-request | Explicit flag: "Ready for refinement round 2" |

### 7.2 Progress Tracking

```markdown
## Pipeline Progress

| Step | Status | Action Needed |
|------|--------|---------------|
| 1. Document Standardization | ✅ Done | — |
| 2. Cross-Paper Understanding | ✅ Done | — |
| 3. Gap Mining | 🔄 In Progress | Waiting for output |
| 4. Innovation Engine | ⏳ Pending | — |
| 5. Research Directions | ⏳ Pending | — |
| 6. Paper Construction | ⏳ Pending | — |

_You can provide feedback after any completed step to refine the output._
```

---

## 8. Summary: Priority Optimization Matrix

| Priority | Optimization | Effort | Impact | Category |
|----------|-------------|--------|--------|----------|
| **P0** | DOI gate for citations | Low | 🟢 High | Hallucination |
| **P0** | Writing order enforcement | Low | 🟢 High | Writing quality |
| **P0** | Novelty cross-check | Low | 🟢 High | Novelty |
| **P1** | Structured comparison matrix | Low | 🟢 High | Reasoning depth |
| **P1** | Gap-innovation alignment | Low | 🟢 High | Innovation quality |
| **P1** | Consistency pass | Medium | 🟢 High | Writing quality |
| **P2** | Multi-pass synthesis refinement | Medium | 🟡 Medium | Reasoning depth |
| **P2** | Field-by-field generation | Medium | 🟡 Medium | Structure |
| **P3** | Automated result abstention | Low | 🟡 Medium | Hallucination |
| **P3** | Progress tracking visualization | Low | 🟢 High | UX |

---

## 9. Quick-Start Optimization Checklist

For immediate implementation (low effort, high impact):

- [x] Add DOI requirement to citation rules *(implemented in SKILL.md)*
- [x] Add `[needs verification]` tag protocol *(implemented)*
- [x] Enforce writing order (Methods first, Abstract last) *(implemented)*
- [x] **AHCS 3-level citation validation integrated** *(docs/ahcs-system.md)*
- [x] **Innovation claim safety rules (no "first ever")** *(innovation-engine.md)*
- [x] **Self-review loop before final output** *(paper-generation.md)*
- [x] **High-risk phrases filter** *(SKILL.md + paper-generation.md)*
- [ ] Add contradiction-forcing prompt to literature analysis
- [ ] Add pipeline progress visualization
- [ ] Add stage-by-stage confirmation flow
- [ ] Add consistency pass after all sections written
