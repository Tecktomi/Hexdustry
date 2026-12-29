function ia_despejar_spawn(){
	with control{
		var _area = get_size(spawn_x, spawn_y, 0, 7), _tierra = terreno_caminable[terreno[# spawn_x, spawn_y]], i = 0, a = 0, b = 0
		var len = array_length(_area)
		for(i = 0; i < len; i += 2){
			a = _area[i]
			b = _area[i + 1]
			if a >= 0 and b >= 0 and a < xsize and b < ysize and (terreno_pared[terreno[# a, b]] or (_tierra and not terreno_caminable[terreno[# a, b]]))
				set_terreno(a, b, terreno_despejado[terreno[# a, b]])
		}
	}
}