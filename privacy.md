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
      All apps and games published by {{ site.title }} follow a privacy-first and offline-first approach. Select an application below to view its dedicated privacy policy URL.
    </p>

    <div class="labs-grid" style="margin-top: 24px;">
      {% assign all_apps = site.apps | sort: "order" %}
      {% for app in all_apps %}
        {% assign p_slug = app.privacy_slug | default: app.slug %}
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

    <h2>General Contact</h2>
    <p>
      For general privacy questions across all apps, email
      <a href="mailto:{{ site.author.email }}" class="text-link">{{ site.author.email }}</a>.
    </p>
  </div>
</section>
