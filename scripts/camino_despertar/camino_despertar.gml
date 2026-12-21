function camino_despertar(edificio = control.null_edificio){
	with control
		if tag_camino_o_tunel[edificio.index] and edificio.punteros[ptre_cargando] = -1 and edificio.punteros[ptre_activo] >= 0 and edificio.carga_total > 0 and not edificio.waiting
			array_disorder_push(edificios_cargando, edificio, ptre_cargando)
}
