function ia_vender(edificio){
	with control{
		var index = edificio.index, a = edificio.a, b = edificio.b, _vida = edificio.vida / edificio_vida[index], i, r
		delete_edificio(edificio)
		for(i = 0; i < array_length(edificio_precio_id[index]); i++){
			r = edificio_precio_id[index, i]
			array_set(jugador_recursos[JUGADOR_IA], r, jugador_recursos[JUGADOR_IA, r] + floor(_vida * edificio_precio_num[index, i] / 2))
		}
		ia_olvidar_fallos(a, b)
	}
}
