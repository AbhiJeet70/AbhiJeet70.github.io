---
layout: page
title: Can we trust what language models decide?
description: Fairness and decision reliability across 245,000+ model responses
img: assets/img/covers/llm.svg
importance: 4
category: research
permalink: /projects/llm-reliability/
---

I do this work in the [THREADS Lab](https://threadslab.org/) at Brock University with [Prof. Naser Ezzati-Jivan](https://threadslab.org/tabs/bio/).

I give many language models the same tasks and compare how they respond, to study how fair and how reliable their decisions are.

The evaluation pipeline runs commercial and open-weight models through one workflow. It checks for missing and duplicate answers, retries failures, and resumes from where it stopped. So far it has collected more than 245,000 responses.

Three manuscripts from this work are under review. I'll share the findings here once they are published.

**Tools:** Python, Azure OpenAI, OpenRouter, open-weight models, Slurm
