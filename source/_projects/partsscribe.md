---
layout: page
title: PartsScribe
description: Turns scanned manual pages into parts lists, and answers questions from the manuals
img: assets/img/covers/partsscribe.webp
importance: 1
category: research and development
permalink: /projects/partsscribe/
---

Upload a page from an equipment manual and get its parts list as a table you can open in Excel. You can also ask about 21,000 parts in four public truck manuals, and every answer shows the pages it came from.

**[Open a finished example](https://partsscribe.vercel.app/scan?example=1)** · **[Try the live app](https://partsscribe.vercel.app)** · **[View the code](https://github.com/AbhiJeet70/PartsScribe)**

<div class="row justify-content-sm-center">
  <div class="col-sm-12 mt-3 mt-md-0">
    {% include figure.liquid loading="eager" path="assets/img/partsscribe.webp" alt="PartsScribe with a page of engine mounting brackets on the left and the parts list read from it on the right." class="img-fluid rounded z-depth-1" zoomable=true %}
  </div>
</div>

Sample page from [Enginuity Bench](https://doi.org/10.57967/hf/8702), Kumar et al. 2026, [Apache 2.0](https://www.apache.org/licenses/LICENSE-2.0).
{: .caption}

#### The problem

AI is quick at copying a parts list, but one wrong character orders the wrong part. The mistake is easy to miss, because a wrong part number looks just like a right one.

#### How it reads a page

<div class="row justify-content-sm-center">
  <div class="col-sm-9 mt-3 mt-md-0">
    {% include figure.liquid loading="lazy" path="assets/img/partsscribe-how.webp" alt="AI reads every row of a manual page, then plain rules check the rows. If none are doubtful, you review the list. If some are, an agent looks again for up to three turns: it can zoom in, fix a cell, confirm a row or ask a person. The rules check its work, and rows that are still unclear go to you." class="img-fluid rounded z-depth-1" zoomable=true %}
  </div>
</div>

- **Plain rules** flag blanks, skipped item numbers, repeated rows, and letters that may be digits.
- **The agent** must zoom in before it changes or confirms a row. It can only change flagged rows, and it stops after three turns.
- **You** see the old value, the new value and the reason for every change.

Free AI models do the reading, and the agent uses the same ones: Google's Gemma 4 first, then Particle 1 and NVIDIA's Nemotron if it's busy. They are reached through OpenRouter, and the agent runs on LangGraph and LangChain.

#### How it answers questions

The 21,000 parts come from [Enginuity Bench](https://huggingface.co/datasets/enginuity2025/enginuity-bench), a public dataset built from US Army truck manuals. I built the search and the answers on top of it.

This is retrieval-augmented generation (RAG). The app finds the manual pages that match the question, and the AI answers only from them. If the answer has a part number that isn't on those pages, the AI tries once more. If it's still wrong, the answer isn't shown.

Search uses a Hugging Face model and Upstash Vector. Other AI apps can search the same pages through a Model Context Protocol (MCP) server, with read-only tools and a daily limit.

The site is written in TypeScript with Next.js and runs on Vercel. Accounts are kept in Neon Postgres, and Python scores the accuracy tests.

#### Why I built it this way

- **Plain rules check the AI's work**, because rules give the same result every time and cost nothing.
- **Part numbers need an exact match**, because a similar number is a different part.
- **The agent stops after three turns**, so it can't loop forever or use up the free limit.

I'm testing it on 52 tables I didn't use while building it. [See the results so far](https://github.com/AbhiJeet70/PartsScribe#results-so-far).

This is my own project. It uses only public manuals, and no code or documents from my internship.
