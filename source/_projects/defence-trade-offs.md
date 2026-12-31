---
layout: page
title: What a defence costs
description: Testing whether existing defences are both safe and accurate
img: assets/img/pruning.png
importance: 3
category: published research
permalink: /projects/defence-trade-offs/
---

Supervised by [Prof. Renata Dividino](https://sites.google.com/view/renatadividino/home), Brock University.

We tested existing defences on three standard graph models, three datasets and five attacks. One defence, pruning with label discard, stopped every attack. It also cut accuracy roughly in half.

<div class="row justify-content-sm-center">
  <div class="col-sm-10 mt-3 mt-md-0">
    {% include figure.liquid loading="lazy" path="assets/img/pruning.png" alt="Prune removes edges between dissimilar nodes. Prune plus label discard also discards the labels of the nodes those edges linked." class="img-fluid rounded z-depth-1" zoomable=true %}
  </div>
</div>

How pruning removes a planted trigger. Figure 2 from the [IEEE Big Data 2024 paper](https://ieeexplore.ieee.org/document/10825720), Dhali and Dividino, © 2024 IEEE.
{: .caption}

| Defence | Attack success (lower is better) | Accuracy (higher is better) |
| :------ | :------------------------------: | :-------------------------: |
| No defence | 96% | 88% |
| Outlier detection | 90% | 79% |
| Prune | 88% | 81% |
| Prune + label discard | **0%** | **45%** |

GCN model on the Cora dataset, averaged over five attacks. Calculated from Table I of the paper.
{: .caption}

No option we tested was both safe and accurate. That's why I started building defences into the model itself, first in [SAGNN+CS](/projects/sagnn-cs/) and then in [SPROUT-GNN](/projects/sprout-gnn/).

[Paper](https://ieeexplore.ieee.org/document/10825720) · [PDF](https://ieeexplore.ieee.org/stamp/stamp.jsp?arnumber=10825720) · [Code](https://github.com/AbhiJeet70/The-Power-of-Many-Investigating-Defense-Mechanisms-for-Resilient-Graph-Neural-Networks)
