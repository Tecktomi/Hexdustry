function ia_hueco_reservado(_index){
	with control{
		var _lista = edificios_jugador_index[JUGADOR_IA, id_overflow], e = null_edificio, v = array_create(0, 0), _huella = array_create(0, 0), _lado = array_create(0, 0), i = 0, j = 0, k = 0, m = 0
		for(i = array_length(_lista) - 1; i >= 0; i--){
			e = _lista[i]
			if not e.mode or (_index = id_planta_de_enriquecimiento) != array_any(e.inputs, function(p){
				return p.index = control.id_refineria_de_metales
			})
				continue
			for(m = 1; m < 6; m += 4){
				_lado = next_to(e.a, e.b, e.dir + m)
				v = get_size(_lado[0], _lado[1], 0, 7)
				for(k = array_length(v) - 1; k >= 0; k--){
					_huella = get_size(v[k & ~1], v[k | 1], k & 1, edificio_size[_index])
					if not check_tile_usado(_lado[0], _lado[1], _huella)
						continue
					for(j = array_length(_huella) - 2; j >= 0; j -= 2)
						if _huella[j] < 0 or _huella[j + 1] < 0 or _huella[j] >= xsize or _huella[j + 1] >= ysize or not ia_reservado[# _huella[j], _huella[j + 1]] or edificio_bool[# _huella[j], _huella[j + 1]]
							break
					if j < 0
						return [v[k & ~1], v[k | 1], k & 1]
				}
			}
		}
		return undefined
	}
}
