---
layout: page
title: Projects
search_title: Cybersecurity Research Projects | HACR Lab
description: Explore HACR Lab research at Montana State University in program analysis, formal methods, machine learning, and large language models (LLMs).
permalink: /projects/
---

## Research

### Recover Models from Program Binaries

Reasoning about the effects of an exploit or a patch depends on a reliable model of how the program behaves. We develop methods that use LLMs to help recover those models from binaries and formal methods to check them.

### Guided Exploit Construction

Code-reuse attacks use existing instructions to change a program’s behavior. We study how type-driven development and proof assistants can be used to construct exploit chains from the bottom up.

### Identify Inlined Functions with Code Embeddings

When a compiler inlines a function, it incorporates that function’s code into its caller, making the original function harder to recognize. We use graph neural networks to produce code embeddings, numerical representations of compiled functions that help identify inlined code.

### Testing Parsers and Document Generators

We use metamorphic testing to find inconsistencies in parsers and document generators. Using software bills of materials (SBOMs) as a test case, we check whether changes that should preserve a document’s meaning also preserve the information that tools read or produce.

## Software

### Blaze

Blaze is an open-source framework for analyzing compiled software without running it. It maps how execution moves across function calls and uses type inference and type checking to help researchers understand how the program handles data.

[BAR 2023 paper (PDF)](https://bar2023.github.io/2023papers/9/bar2023-final9.pdf) · [GitHub repository](https://github.com/kudu-dynamics/blaze-platform)
