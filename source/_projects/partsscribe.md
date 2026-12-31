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

#### What I found

I tested against a public benchmark. Before trusting its answer key, I compared it with the printed pages. **8.3% of the part numbers in the answer key were wrong** (78 of the 944 I checked). An AI had written the answers, so a model that read the page correctly could be marked wrong.

I published the [corrections](https://github.com/AbhiJeet70/PartsScribe/blob/main/results/key-fixes.json), and I score with both versions of the key.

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

This is retrieval-augmented generation (RAG). The app finds the manual pages that match the question, and the AI answers only from them. If the answer has a part number that isn't on those pages, the AI tries once more. If it's still wrong, the answer isn't shown.

Search uses a Hugging Face model and Upstash Vector. Other AI apps can search the same pages through a Model Context Protocol (MCP) server, with read-only tools and a daily limit.

The site is written in TypeScript with Next.js and runs on Vercel. Accounts are kept in Neon Postgres, and Python scores the accuracy tests.

#### The limits

- I don't know yet if the agent beats one simple AI call. The simple call got all 53 practice rows right. My first version got 47: it cut off a table, which lost five rows, and misread one letter. I changed how it reads the page, and a test on 52 new tables will show if that helped.
- The rules can't notice a wrong value that looks normal, so important values still need a person.
- Manual search put the right page in its top five for 40 of 50 questions when the truck was chosen. I used the same questions to pick the search method, so new ones may do a little worse. I haven't measured how often the written answers are right.

This is my own project. It uses only public manuals, and no code or documents from my internship.
