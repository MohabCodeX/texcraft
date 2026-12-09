---
class:
tags:
  - work/mycourses/rules
source:
related:
author:
description:
updated: 2026-02-15
date: 2026-02-15
categories:
  - "[[Evergreen]]"
---
## 📌 Lecture Notes Writing Protocol (LaTeX-Oriented)

Use the following rules when drafting lecture notes:

### 1. Structure Before Content

- Begin with a clear problem statement before any definition.
    
- Organize the document into logically separated sections:
    
    - Motivation
        
    - Core Idea
        
    - Formal Definition
        
    - Theorem / Property (if applicable)
        
    - Proof (if needed)
        
    - Implementation / Algorithm
        
    - Example
        
    - Edge Cases
        
    - Common Misconceptions
        
    - Big Picture Context
        

Do not mix explanation and formalism randomly.

---

### 2. Precision Over Volume

- Avoid repeating verbal explanations from class.
    
- Replace long explanations with:
    
    - Formal definitions
        
    - Compact mathematical expressions
        
    - Structured pseudocode
        
- Prefer one deep example over multiple shallow ones.
    
- Remove redundant examples that demonstrate the same concept.
    

Every paragraph must introduce new information.

---

### 3. Formal Writing Standards

- Use consistent notation throughout.
    
- Define every symbol before using it.
    
- Avoid ambiguous language such as “obviously”, “clearly”, “easy”.
    
- Use theorem environments properly:
    
    - `definition`
        
    - `theorem`
        
    - `lemma`
        
    - `proposition`
        
    - `corollary`
        
- If something is assumed knowledge, explicitly state the prerequisite instead of re-explaining it.
    

---

### 4. Mathematical Hygiene

- Separate inline math `$...$` from display math `\[...\]` properly.
    
- Align multi-step derivations.
    
- Avoid mixing prose and equations in the same visual block.
    
- Use consistent variable naming conventions.
    
- Do not change symbols midway unless explicitly redefined.
    

---

### 5. Algorithm Presentation Rules

- Present algorithms in structured pseudocode.
    
- Clearly define:
    
    - Input
        
    - Output
        
    - Preconditions
        
    - Postconditions
        
- Add time and space complexity analysis.
    
- Explain why the complexity holds (not just the result).
    

---

### 6. Cognitive Friction Layer

Include at least one:

- Counterexample
    
- Edge case
    
- Failure scenario
    
- Common misconception
    

Explicitly label it as:

> Common Mistake  
> Counterexample  
> Why This Fails

This prevents shallow memorization.

---

### 7. Visual and Structural Clarity

- Use clear section hierarchy (`\section`, `\subsection`, `\subsubsection`)
    
- Avoid excessive bold text.
    
- Use itemized lists only when logical grouping is required.
    
- Ensure consistent spacing and formatting.
    
- Keep line length readable (avoid dense paragraph walls).
    

---

### 8. Big Picture Integration

End each lecture with a short section:

- Where this concept appears in computer science
    
- How it connects to previous topics
    
- What problem it enables solving
    

Never end on a definition. End on meaning.

---

### 9. Intellectual Discipline Rule

Before finalizing, ask:

- Does every section justify its existence?
    
- Is anything repeated at the same abstraction level?
    
- Is there conceptual progression?
    
- Could a student reconstruct the idea from these notes alone?
    

If not, refine.

---

### 10. Minimalism Principle

If removing a paragraph does not reduce understanding, delete it.

Density beats length.

---
### 11. Exercise / Practice Problem Guidelines

When adding exercises to lecture notes:

- Start each exercise with a **clear problem statement**:
    - Specify inputs, outputs, and context.
    - Avoid vague wording.

- Focus on **one core concept per exercise**:
    - Reinforce the key idea of the lecture.
    - Avoid mixing multiple unrelated topics in a single problem.

- Include **variations and edge cases**:
    - Ask for boundary conditions.
    - Include tricky or common mistake scenarios.
    - Label these explicitly if needed:
        > Edge Case  
        > Common Mistake

- Use **structured formatting in LaTeX**:
    - Number exercises clearly: `Exercise 1`, `Exercise 2`, …
    - Optionally include `\begin{problem}` environments if using a custom class.
    - Use `enumerate` or `itemize` for multi-part exercises.

- Include **Hints / Partial Solutions** (optional):
    - Keep hints concise.
    - Reveal strategy without giving full answer.

- Include **Solution Blocks** separately:
    - Can be hidden or at the end of notes.
    - Clearly link solutions to exercises.

- Maintain **alignment with lecture flow**:
    - Exercises should reinforce core ideas immediately after introducing them.
    - Avoid exercises on concepts not yet explained.

- **Cognitive engagement check**:
    - Each exercise should make the student pause, think, and apply knowledge.
    - Avoid exercises that are purely mechanical or recall-only.

- Keep **consistency in notation and formatting**:
    - Match symbols used in lecture.
    - Use consistent LaTeX math formatting.

- **Optional extensions for advanced students**:
    - Add challenges that connect multiple concepts.
    - Label these separately as “Advanced Problem” or “Challenge”.


This protocol turns your LaTeX file from “notes” into a structured intellectual artifact.

Now here’s the subtle meta-layer:  
LaTeX is not about formatting. It forces hierarchical thinking. If your document feels messy, your understanding probably is too.

A well-written lecture note should read like a small research paper — not like a blackboard transcript.
