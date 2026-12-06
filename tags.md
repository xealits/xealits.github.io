---
layout: page
title: Index
permalink: /tags
---


# Projects

{% assign project_groups = site.projects
    | group_by_exp: "proj", "proj.relative_path | split: '/' | slice 2, 2" %}

{% assign project_slugs = '' | split: '' %}

{% for proj_group in project_groups %}
  {% assign proj_descr_pages = proj_group.items | where: "project_description", true %}
  {% for descr_page in proj_descr_pages %}
  {% assign project_slugs = project_slugs | append: descr_page.title | slugify %}
<a name="{{descr_page.title | slugify}}"></a>
<a class="smallcaps nav" href="{{ descr_page.url }}">{{descr_page.title}}</a> - {{ descr_page.description }}
<summary>
{{ descr_page.excerpt }}
</summary>
  {% endfor %}

  {% assign proj_other_pages = proj_group.items | where_exp: "post", "post.project_description == nil" %}
  {% if proj_other_pages.size > 0 %}
<div>
      Related posts: {%- for post in proj_other_pages -%}
        <span> </span> <a href="{{ post.url }}">{{ post.title }}</a>
      {%- endfor -%}
</div>
  {% endif %}
{% endfor %}

{%- assign site_posts_sorted = site.posts | sort: "title" -%}

# Other categories

{% assign site_categories_names = '' | split: '' %}
{% for cat in site.categories %}
  {% assign cat_name = cat | first %}
  {% assign site_categories_names = site_categories_names | append: '|' | append: cat_name %}
{% endfor %}

{% assign site_categories_sorted = site_categories_names | split: '|' | sort %}
{% for cat_name in site_categories_sorted %}
  {% assign cat_slug = cat_name | slugify %}

  {%- if cat_slug contains "projects" -%}
  {%- elsif project_slugs contains cat_slug -%}
  {%- else -%}
  <a name="{{cat_slug}}"></a>
  <a class="smallcaps nav" href="{{site.baseurl}}/tags.html#{{ cat_slug }}">{{cat_name}}:</a>
  {%- for post in site_posts_sorted -%}
    {%- if post.categories contains cat_name -%}
<span class="eighthgutter"> </span> [{{ post.title }}]({{post.url}})
    {%- endif -%}
  {%- endfor -%}
  {%- endif -%}
{% endfor %}


# Tags

{% assign site_tags_sorted = site.tags | sort %}
{% for tag in site_tags_sorted %}
  {% assign tag_name = tag | first %}
  {% assign tag_slug = tag_name | slugify %}
  <a name="{{tag_slug}}"></a>
  <a class="smallcaps nav" href="{{site.baseurl}}/tags.html#{{tag_slug}}">#{{tag_name}}:</a>
  {%- for post in site_posts_sorted -%}
    {%- if post.tags contains tag_name -%}
<span class="eighthgutter"> </span> [{{ post.title }}]({{post.url}})
    {%- endif -%}
  {%- endfor -%}
{% endfor %}

