---
layout: default
title: "Privacy Policies"
permalink: /privacy/
---

<section class="section">
  <div class="container prose-container">
    <h1>Privacy Policies</h1>
    <p class="app-meta">{{ site.title }} ({{ site.domain_label }})</p>
    <p>
      All apps, games, and browser extensions published by {{ site.title }} follow a privacy-first and offline-first approach. Select a product below to view its dedicated privacy policy URL.
    </p>

    <h2>Android Apps &amp; Games</h2>
    <div class="labs-grid" style="margin-top: 16px;">
      {% assign all_apps = site.apps | sort: "order" %}
      {% assign listed_slugs = "" %}
      {% for app in all_apps %}
        {% assign p_slug = app.privacy_slug | default: app.slug %}
        {% assign listed_slugs = listed_slugs | append: "|" | append: p_slug | append: "|" | append: app.slug | append: "|" %}
        <article class="lab-card">
          <div class="lab-top">
            <h3>
              <a href="{{ '/privacy/' | append: p_slug | append: '/' | relative_url }}" class="card-title-link">{{ app.title }}</a>
            </h3>
            <span class="badge badge-{{ app.status_color | default: 'emerald' }}">{{ app.status_label }}</span>
          </div>
          {% if app.package_id and app.package_id != "" %}
            <p style="margin-bottom: 10px;"><code>{{ app.package_id }}</code></p>
          {% endif %}
          <a href="{{ '/privacy/' | append: p_slug | append: '/' | relative_url }}" class="text-link">
            /privacy/{{ p_slug }}/ &rarr;
          </a>
        </article>
      {% endfor %}
    </div>

    {% assign extra_policies = "" | split: "" %}
    {% for item in site.privacy %}
      {% assign token = "|" | append: item.slug | append: "|" %}
      {% unless listed_slugs contains token %}
        {% assign extra_policies = extra_policies | push: item %}
      {% endunless %}
    {% endfor %}

    {% if extra_policies.size > 0 %}
    <h2 style="margin-top: 32px;">Other Apps &amp; Browser Extensions</h2>
    <div class="labs-grid" style="margin-top: 16px;">
      {% for item in extra_policies %}
        <article class="lab-card">
          <div class="lab-top">
            <h3>
              <a href="{{ item.url | relative_url }}" class="card-title-link">{{ item.title | default: item.slug }}</a>
            </h3>
            <span class="badge badge-blue">Policy</span>
          </div>
          {% if item.app_id and item.app_id != "" %}
            <p style="margin-bottom: 10px;"><code>{{ item.app_id }}</code></p>
          {% endif %}
          <a href="{{ item.url | relative_url }}" class="text-link">
            {{ item.url }} &rarr;
          </a>
        </article>
      {% endfor %}
    </div>
    {% endif %}

    <h2>General Contact</h2>
    <p>
      For general privacy questions across all apps, email
      <a href="mailto:{{ site.author.email }}" class="text-link">{{ site.author.email }}</a>.
    </p>
  </div>
</section>
