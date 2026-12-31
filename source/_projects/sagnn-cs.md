---
layout: page
title: SAGNN+CS
description: The first model I designed with a defence inside it
img: assets/img/sagnn_cs.png
importance: 2
category: published research
permalink: /projects/sagnn-cs/
---

Supervised by [Prof. Renata Dividino](https://sites.google.com/view/renatadividino/home), Brock University.

SAGNN+CS gives more weight to neighbours that are alike, so a planted connection has less influence on the answer.

<div class="row justify-content-sm-center">
  <div class="col-sm-10 mt-3 mt-md-0">
    {% include figure.liquid loading="lazy" path="assets/img/sagnn_cs.png" alt="SAGNN+CS design: three filtered views of the input graph are processed separately, then combined to make a prediction." class="img-fluid rounded z-depth-1" zoomable=true %}
  </div>
</div>

Figure 2 from the [SAGNN+CS paper](https://caiac.pubpub.org/pub/s0xf3xtc), Dhali and Dividino 2025, [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
{: .caption}

#### What we found

- Attack success on Cora was 0–10%, against 90–100% on standard models.
- It stayed at 5% or less on CiteSeer and PubMed.
- On CiteSeer, the original SAGNN was still more accurate.

[Paper](https://caiac.pubpub.org/pub/s0xf3xtc) · [PDF](/assets/pdf/sagnn-cs-2025.pdf) · [Code](https://github.com/AbhiJeet70/SAGNN_CS__A_Resilient_Graph_Neural_Network_Framework_Against_Backdoor_Threats)
