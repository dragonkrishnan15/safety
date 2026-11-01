# Tree-of-Thought (ToT) & Strategic Decision Protocol
*Cognitive Scaffolding for Principal-Grade Architecture and Problem Solving*

When an AI model generates the first solution that comes to mind, it regresses to the probabilistic mean of its training data. The **Tree-of-Thought (ToT)** protocol forces the model to deliberate, branch, score trade-offs, and prune bad options before writing a single line of code.

---

## 1. When to Trigger ToT
Trigger ToT whenever:
- Task complexity is `SIZE=standard` or `SIZE=complex`.
- Architectural choices involve one-way doors (data models, state management, API contracts, breaking visual changes).
- Multiple viable patterns exist and the user prompt is underspecified.

---

## 2. The 3-Path Exploration Rubric

Before code generation, the agent must formulate **three divergent solution paths**:

```
                          ┌────────────────────────┐
                          │   PROBLEM STATEMENT    │
                          └───────────┬────────────┘
                                      │
            ┌─────────────────────────┼─────────────────────────┐
            ▼                         ▼                         ▼
      [PATH A: CONSERVATIVE]    [PATH B: IDIOMATIC]       [PATH C: SPECIALIZED]
      • Minimal code churn      • Modern clean arch       • High performance / scale
      • Preserves existing      • Best practices          • Domain-specific engine
      • Zero new dependencies   • Refactors root debt     • Custom data structure
```

### Path Scoring Matrix (0–10 Scale)

Every path is evaluated across five objective criteria:

| Evaluation Dimension | Description | Weight |
| :--- | :--- | :---: |
| **Blast Radius** | How localized is the change? (10 = strictly isolated, 0 = touches entire repo) | 25% |
| **Reversibility** | Can this be rolled back cleanly in 1 commit? (10 = trivial, 0 = irreversible) | 20% |
| **Maintenance Cost** | How readable and maintainable will this be in 12 months? | 20% |
| **Performance / UX** | Speed, accessibility, memory overhead, and frame rate. | 20% |
| **Token & Time Cost** | Implementation velocity and token economy. | 15% |

---

## 3. The Adversarial "Inner Critic" Pass (Red-Teaming)

Once the winning path is chosen, the agent must conduct a rapid 2-perspective red-team audit:

### Perspective 1: The Staff Systems Engineer
- *"Where is the race condition, network drop failure, or unhandled promise rejection?"*
- *"Does this leak internal database models or entities to the frontend client?"*
- *"Are writes idempotent? What happens if this endpoint is called twice simultaneously?"*

### Perspective 2: The Executive Design Director
- *"Does this screen look like an amateur generated it from a generic template?"*
- *"Is the cognitive load too high? Are we showing 10 tools when the user only needs 1?"*
- *"What is the empty state? What is the loading skeleton? How does keyboard navigation feel?"*

---

## 4. Example Output Schema in Agent Thinking

```markdown
### Tree-of-Thought Decision Card
- **Path A (Conservative)**: Patch existing switch-statement in index.js (+12 lines, low blast radius, tech debt remains). Score: 6.8/10
- **Path B (Idiomatic - Recommended)**: Decouple event dispatcher into dedicated handler module with typed contracts. Score: 8.9/10
- **Path C (Specialized)**: Implement full event-sourcing with web-worker offload. Score: 7.1/10 (Overkill for current volume).

**Decision**: Select Path B.  
**Pre-Mortem**: Potential risk is circular imports if handler depends on root state.  
**Mitigation**: Pass state dependencies as pure function arguments.
```
