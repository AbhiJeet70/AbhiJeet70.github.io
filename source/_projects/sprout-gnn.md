---
layout: page
title: SPROUT-GNN
description: A graph model with its defence against hidden attacks built in
img: assets/img/sprout_architecture.png
importance: 1
category: published research
permalink: /projects/sprout-gnn/
---

Supervised by [Prof. Renata Dividino](https://sites.google.com/view/renatadividino/home), Brock University.

#### The problem

An attacker can plant a small pattern in the data an AI model learns from. The model still looks normal in everyday tests. When the pattern appears later, it gives the answer the attacker chose.

<div class="row justify-content-sm-center">
  <div class="col-sm-10 mt-3 mt-md-0">
    {% include figure.liquid loading="lazy" path="assets/img/attack.png" alt="Trigger nodes attached to a training graph. Without a defence the model gives the wrong answer. With a defence it gives the right one." class="img-fluid rounded z-depth-1" zoomable=true %}
  </div>
</div>

Figure 1 from the [SAGNN+CS paper](https://caiac.pubpub.org/pub/s0xf3xtc), Dhali and Dividino 2025, [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
{: .caption}

Defences are usually added around a finished model. In our [earlier tests](/projects/defence-trade-offs/), the only one that stopped every attack also cut accuracy roughly in half.

#### The idea

Build the defence into the model. SPROUT-GNN looks at the data in three ways. One keeps each point's full surroundings. The other two leave out points that don't resemble their neighbours or sit far from their group, where planted triggers tend to show up.

<div class="row justify-content-sm-center">
  <div class="col-sm-10 mt-3 mt-md-0">
    {% include figure.liquid loading="lazy" path="assets/img/sprout_architecture.png" alt="SPROUT-GNN design: three views of the input graph, the full surroundings, one without far-off nodes and one without edges between dissimilar nodes, are processed separately and combined." class="img-fluid rounded z-depth-1" zoomable=true %}
  </div>
</div>

SPROUT-GNN architecture. Figure 3 from the [CASCON 2025 paper](https://ieeexplore.ieee.org/abstract/document/11344133), Dhali and Dividino, © 2025 IEEE.
{: .caption}

#### The result

{% include sprout_chart.liquid %}

Attack success on the Cora dataset. Lower is better. SPROUT-GNN's accuracy on clean data stayed at 87–88%.
{: .caption}

#### The limits

- One attack, GTA, still worked 20% of the time on Cora.
- Some other higher-order models resisted attacks about as well.
- It was tested on three research datasets. Larger real-world data is the next step.

The research artifact was awarded [both IEEE artifact badges](https://www.computer.org/csdl/pds/api/csdl/proceedings/download-article/2dvK7wDGuaY/pdf) at CASCON 2025: Open Research Object and Research Object Reviewed.

[Paper](https://ieeexplore.ieee.org/abstract/document/11344133) · [PDF](https://ieeexplore.ieee.org/stamp/stamp.jsp?arnumber=11344133) · [Code](https://github.com/AbhiJeet70/SPROUT_GNN) · [Archived artifact](https://doi.org/10.5281/zenodo.17095064)
