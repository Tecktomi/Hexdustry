function enlazar(_emisor, _receptor, dir = -1){
	with control{
		var e = _emisor.index, r = _receptor.index, i = 0, flag = false, _vuelta = dir < 0 ? -1 : (dir + 3) mod 6
		if not _emisor.emisor or not _receptor.receptor or e = id_tunel
			exit
		flag = edificio_output_all[e] or edificio_input_all[r]
		for(i = 0; i < rss_max and not flag; i++)
			flag = _emisor.carga_output[i] and _receptor.carga_input[i]
		if not flag or
			(tag_edificio_cinta[e] and not toca_lado(_emisor, 0, 0, _receptor, dir)) or
			(tag_edificio_entrada_triple[e] and not toca_lado(_emisor, 5, 7, _receptor, dir)) or
			(e = id_tunel_salida and not toca_lado(_emisor, 2, 4, _receptor, dir)) or
			(tag_edificio_cinta[r] and toca_lado(_receptor, 0, 0, _emisor, _vuelta)) or
			(tag_edificio_cinta_reforzada[r] and not tag_edificio_cinta_reforzada[e] and not toca_lado(_receptor, 3, 3, _emisor, _vuelta)) or
			((tag_edificio_entrada_triple[r] or r = id_tunel) and not toca_lado(_receptor, 2, 4, _emisor, _vuelta))
			exit
		flag = not array_contains(_emisor.outputs, _receptor)
		if flag{
			array_push(_receptor.inputs, _emisor)
			array_push(_emisor.outputs, _receptor)
		}
		if dir >= 0 and tag_edificio_cinta[r]
			camino_calcular_in(_receptor)
		if flag and _emisor.waiting and not CARGANDO
			mover(_emisor)
	}
}
