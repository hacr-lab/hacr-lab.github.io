<ul class="team-list">
{% for member in include.members %}
  <li>
    <a class="team-member" href="{{ member.url | relative_url }}">
      {% if member.image %}
      <img class="team-portrait" src="{{ member.image | relative_url }}" alt="" width="240" height="240" loading="lazy">
      {% endif %}
      <span>{{ member.name | escape }}{% if member.handle %} ({{ member.handle | escape }}){% endif %}</span>
    </a>
  </li>
{% endfor %}
</ul>
