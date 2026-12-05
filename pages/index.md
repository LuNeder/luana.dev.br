---
title: Pages
description: More permanent or constantly updated pages what wouldn't fit in the Blog, almost like a Wiki of some sort.
collection_src: wiki
layout: blog
---

<ul>
  {% for post in site.wiki %}
  {% unless post.hidden %}
    <li>
      <a href="{{ post.url }}">{{ post.title }}</a>
    </li>
  {% endunless %}
  {% endfor %}
</ul>
