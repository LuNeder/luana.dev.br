#### {{ restaurant.name }}
  - Link: [{{ restaurant.link }}]({{ restaurant.link }}){% if restaurant.works and restaurant.works != "untested" %}
  - Pagamento Online (Pix): {% if restaurant.pix %}✅{% else %}❌{% endif %}
  - Pagamento Online (Cartão): {% if restaurant.cardonline %}✅{% else %}❌{% endif %}
  - Pagamento na Entrega: {% if restaurant.maquininha %}✅{% else %}❌{% endif %}{% endif %}
  {% if restaurant.comment %}- Comentário: {{ restaurant.comment }}{% endif %}