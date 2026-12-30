function ia_crear_pozo(a, b){
	with control{
		var _pozo = get_size(a, b, 0, 5), _area = get_size(a, b, 0, 7), i = 0
		ia_pozo_a = a
		ia_pozo_b = b
		for(i = array_length(_area) - 2; i >= 0; i -= 2)
			set_terreno(_area[i], _area[i + 1], check_tile_usado(_area[i], _area[i + 1], _pozo) ? idt_petroleo : idt_piedra)
	}
}
