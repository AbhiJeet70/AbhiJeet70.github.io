---
layout: page
title: Can we trust what language models decide?
description: Fair AI, governance and observability research across 245,000+ model responses
img: assets/img/covers/llm.webp
importance: 2
category: research and development
permalink: /projects/llm-reliability/
---

I do this work in the [THREADS Lab](https://threadslab.org/) at Brock University with [Prof. Naser Ezzati-Jivan](https://threadslab.org/tabs/bio/).

I give many language models the same tasks and compare how they respond, to study how fair and how reliable their decisions are.

<div class="row justify-content-sm-center">
  <div class="col-sm-9 mt-3 mb-3 mt-md-0">
    {% include figure.liquid loading="eager" path="assets/img/llm-how.webp" alt="Commercial and open-weight AI models get the same tasks. The pipeline checks for missing and duplicate answers and retries failures. More than 245,000 answers are saved, then compared for fairness and reliability." class="img-fluid rounded z-depth-1" zoomable=true %}
  </div>
</div>

The evaluation pipeline runs commercial and open-weight models through one workflow. It checks for missing and duplicate answers, retries failures, and resumes from where it stopped. So far it has collected more than 245,000 responses.

This is research for responsible AI. **Fairness** asks if a model treats people equally. **Governance** asks if it's reliable enough to be trusted with a decision, and who checks it. **Observability** means recording what each model did, so problems can be seen and traced. Here, the pipeline keeps every model's answers and shows which ones are missing, repeated or failed.

One paper from this work was accepted at ACM TRUST 2027, and two manuscripts are under review. I'll share the findings here once they are published.

**Tools:** Python, Azure OpenAI, OpenRouter, open-weight models, Slurm
