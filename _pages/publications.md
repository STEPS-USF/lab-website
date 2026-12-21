---
layout: page
title: Publications
permalink: /publications/
nav: true
nav_order: 3
---

<div class="publications">

<h2>Conference</h2>
{% bibliography --query @inproceedings[track != demo] %}

<h2>Journal</h2>
{% bibliography --query @article %}

<h2>Tool Demos</h2>
{% bibliography --query @inproceedings[track = demo] %}

</div>
