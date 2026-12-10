function preparar_nucleo(a, b){
	with control{
		var area = get_size(a, b, 0, 7), len = array_length(area), i, aa, bb
		for(i = 0; i < len;){
			aa = area[i++]
			bb = area[i++]
			if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize
				continue
			if not terreno_caminable[terreno[# aa, bb]]
				terreno[# aa, bb] = terreno_despejado[terreno[# aa, bb]]
			ore[# aa, bb] = -1
			ore_amount[# aa, bb] = 0
		}
		while array_length(edificios_index[id_nucleo]) > 0
			delete_edificio(edificios_index[id_nucleo][0])
		nucleos[jugador] = add_edificio(0, 0, a, b)
		jugador_recursos[jugador] = array_create(rss_max, 0)
		array_set(jugador_recursos[jugador], idr_cobre, 100)
		array_copy(carga_inicial, 0, jugador_recursos[jugador], 0, rss_max)
	}
}