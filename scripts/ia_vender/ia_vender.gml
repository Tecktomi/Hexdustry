function ia_vender(edificio){
	with control{
		var index = edificio.index, a = edificio.a, b = edificio.b, _vida = edificio.vida / edificio_vida[index], i = 0, r = 0
		var len = 0
		delete_edificio(edificio)
		len = array_length(edificio_precio_id[index])
		for(i = 0; i < len; i++){
			r = edificio_precio_id[index, i]
			array_set(jugador_recursos[JUGADOR_IA], r, jugador_recursos[JUGADOR_IA, r] + floor(_vida * equipo_precio_num[JUGADOR_IA][index, i] / 2))
		}
		ia_olvidar_fallos(a, b)
	}
}
