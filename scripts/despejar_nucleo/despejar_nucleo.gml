function despejar_nucleo(a, b, _post = false){
	with control{
		var area = get_size(a, b, 0, 7), len = array_length(area), i = 0, aa = 0, bb = 0
		for(i = 0; i < len;){
			aa = area[i++]
			bb = area[i++]
			if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize
				continue
			if not terreno_caminable[terreno[# aa, bb]]{
				if _post
					set_terreno(aa, bb, terreno_despejado[terreno[# aa, bb]])
				else
					terreno[# aa, bb] = terreno_despejado[terreno[# aa, bb]]
			}
			ore[# aa, bb] = -1
			ore_amount[# aa, bb] = 0
		}
	}
}