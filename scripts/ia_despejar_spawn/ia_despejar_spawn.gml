function ia_despejar_spawn(){
	with control{
		var _area = get_size(spawn_x, spawn_y, 0, 7), _tierra = terreno_caminable[terreno[# spawn_x, spawn_y]], _i, _a, _b
		for(_i = 0; _i < array_length(_area); _i += 2){
			_a = _area[_i]
			_b = _area[_i + 1]
			if _a >= 0 and _b >= 0 and _a < xsize and _b < ysize and (terreno_pared[terreno[# _a, _b]] or (_tierra and not terreno_caminable[terreno[# _a, _b]]))
				set_terreno(_a, _b, terreno_despejado[terreno[# _a, _b]])
		}
	}
}