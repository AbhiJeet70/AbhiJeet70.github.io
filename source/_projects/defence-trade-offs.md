---
layout: page
title: What a defence costs
description: Testing whether existing defences are both safe and accurate
img: assets/img/covers/tradeoff.svg
importance: 3
category: research
permalink: /projects/defence-trade-offs/
---

We tested existing defences on three standard graph models, three datasets and five attacks. One defence, pruning with label discard, stopped every attack. It also cut accuracy roughly in half.

| Defence | Attack success (lower is better) | Accuracy (higher is better) |
| :------ | :------------------------------: | :-------------------------: |
| No defence | 96% | 88% |
| Outlier detection | 90% | 79% |
| Prune | 88% | 81% |
| Prune + label discard | **0%** | **45%** |

GCN model on the Cora dataset, averaged over five attacks. Calculated from Table I of the paper.
{: .caption}

No option we tested was both safe and accurate. That's why I started building defences into the model itself, first in [SAGNN+CS](/projects/sagnn-cs/) and then in [SPROUT-GNN](/projects/sprout-gnn/).

[Paper](https://ieeexplore.ieee.org/document/10825720) · [Code](https://github.com/AbhiJeet70/The-Power-of-Many-Investigating-Defense-Mechanisms-for-Resilient-Graph-Neural-Networks)
