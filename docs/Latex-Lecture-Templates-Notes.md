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
\documentclass[11pt]{article}

% ---------- Packages ----------
\usepackage[a4paper,margin=1in]{geometry}
\usepackage{amsmath, amssymb, amsthm}
\usepackage{mathtools}
\usepackage{algorithm}
\usepackage{algpseudocode}
\usepackage{hyperref}
\usepackage{enumitem}

% ---------- Theorem Environments ----------
\newtheorem{definition}{Definition}
\newtheorem{theorem}{Theorem}
\newtheorem{lemma}{Lemma}
\newtheorem{proposition}{Proposition}
\newtheorem{corollary}{Corollary}

% ---------- Custom Commands ----------
\newcommand{\R}{\mathbb{R}}
\newcommand{\N}{\mathbb{N}}

% ---------- Document ----------
\begin{document}

\title{Course Name \\ Lecture X: Topic Title}
\author{Your Name}
\date{}
\maketitle

% -------------------------------------------------
\section{Motivation}

Describe the core problem clearly.
Why is this concept needed?
What fails without it?

% -------------------------------------------------
\section{Core Idea}

State the fundamental insight in 2--4 precise sentences.
No storytelling. No redundancy.

% -------------------------------------------------
\section{Formal Definition}

\begin{definition}
Provide a mathematically precise definition.
Define all symbols before using them.
\end{definition}

% -------------------------------------------------
\section{Key Properties / Theorems}

\begin{theorem}
State the main theoretical result.
\end{theorem}

\begin{proof}
Provide a structured, logically clear proof.
Avoid skipping reasoning steps.
\end{proof}

% -------------------------------------------------
\section{Algorithm (if applicable)}

\begin{algorithm}
\caption{Algorithm Name}
\begin{algorithmic}[1]
\Require Input description
\Ensure Output description
\State Initialization
\While{condition}
    \State Step
\EndWhile
\State \Return Result
\end{algorithmic}
\end{algorithm}

\subsection*{Complexity Analysis}
Explain time and space complexity.
Justify why the bound holds.

% -------------------------------------------------
\section{Worked Example}

Provide one deep example.
Show intermediate reasoning.
Highlight edge cases.

% -------------------------------------------------
\section{Common Mistakes}

\begin{itemize}[leftmargin=*]
    \item Misconception 1
    \item Misconception 2
\end{itemize}

% -------------------------------------------------
\section{Limits and Edge Cases}

When does this method fail?
What assumptions are required?

% -------------------------------------------------
\section{Big Picture}

How does this connect to:
\begin{itemize}
    \item Previous lectures?
    \item Real-world systems?
    \item Other CS domains?
\end{itemize}

End with conceptual integration, not repetition.

\end{document}
