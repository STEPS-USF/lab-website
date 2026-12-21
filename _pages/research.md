---
layout: page
title: Research
permalink: /research/
nav: true
nav_order: 4
---

## Smart home and IoT security

Smart homes combine devices, companion apps, and automations from many vendors. We analyze how home automation platforms protect the state that devices share, measure the security of IoT apps across the whole market, and build ways to test a home under realistic use.

<div class="publications">
{% bibliography --query @*[area ~= iot] %}
</div>

## Privacy practices and policies

We examine what organizations say about personal data and what they do with it. Past work covers the privacy policies of smart home products and the data practices of political campaign websites in the 2020 US elections.

<div class="publications">
{% bibliography --query @*[area ~= privacy] %}
</div>

## Evaluating security tools

Developers rely on static analysis tools to find vulnerabilities, but those tools have blind spots of their own. We use mutation testing to find flaws in the tools systematically, including data leak detectors for Android and detectors of cryptographic API misuse.

<div class="publications">
{% bibliography --query @*[area ~= tools] %}
</div>

## Security and privacy of LLM systems

With the advancement of LLMs, we are now exploring the security and privacy implications of these powerful models.
