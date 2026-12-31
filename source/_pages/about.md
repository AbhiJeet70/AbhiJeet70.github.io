---
layout: about
title: about
permalink: /
subtitle: I build and test AI agents, with a background in AI safety research

profile:
  align: right
  image: headshot-brock.jpg
  image_alt: Portrait of Abhijeet Dhali
  image_circular: false
  more_info: >
    <p>Toronto, Ontario</p>
    <p>MSc Computer Science, Brock University</p>

selected_projects:
  - title: PartsScribe
    badge: Agentic AI
    color: "#1f5f9e"
    image: /assets/img/covers/partsscribe.webp
    text: Turns scanned manual pages into parts lists, and answers questions from the manuals
    note: Live app, 2026
    links:
      - { name: Live app, url: "https://partsscribe.vercel.app" }
      - { name: Code, url: "https://github.com/AbhiJeet70/PartsScribe" }
      - { name: Summary, url: /projects/partsscribe/ }
  - title: Can we trust what language models decide?
    badge: AI governance
    color: "#8a5a10"
    image: /assets/img/covers/llm.webp
    text: Fair AI, governance and observability research across 245,000+ model responses
    note: THREADS Lab, Brock University. One paper accepted, two manuscripts under review
    links:
      - { name: Summary, url: /projects/llm-reliability/ }
selected_papers: true # papers marked selected in papers.bib follow the projects
social: true

announcements:
  enabled: true
  limit: 3

latest_posts:
  enabled: false
---

My research is mainly about **AI safety**: secure AI, responsible and fair AI, AI governance and AI observability. I study how AI models fail, and I want to build ones that hold up.

I built [PartsScribe](/projects/partsscribe/), a live app that turns a scanned manual page into a parts list you can open in Excel. You can also ask about 21,000 parts in four truck manuals, and every answer shows the pages it came from. Through [Mitacs](https://www.mitacs.ca) and [Interconnect Dynamics](https://i-interconnect.com/), I also built an [AI application that reads engineering documents](/projects/document-extraction/).

In the [THREADS Lab](https://threadslab.org/) with [Prof. Naser Ezzati-Jivan](https://threadslab.org/tabs/bio/), I study [how fair and reliable the decisions of large language models are](/projects/llm-reliability/). One paper was accepted at ACM TRUST 2027 and two manuscripts are under review, based on tests of more than 245,000 model responses.

My [MSc thesis](https://hdl.handle.net/10464/19694) at [Brock University](https://brocku.ca), supervised by [Prof. Renata Dividino](https://sites.google.com/view/renatadividino/home), was about hidden "backdoor" attacks on graph neural networks: a model learns a planted pattern, looks normal in everyday tests, then gives the answer an attacker chose. I designed two models with a defence built in. On one benchmark, attacks that succeeded 70–97% of the time on a standard model succeeded 0–20% of the time on [SPROUT-GNN](/projects/sprout-gnn/).

**I'm looking for an industry role** where I can test AI systems properly and help build ones people can rely on. You can start with my [projects](/projects/), [publications](/publications/) or [CV](/cv/) ([PDF](/assets/pdf/Abhijeet-Dhali-CV.pdf)).
