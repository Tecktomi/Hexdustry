function ia_red_bateria(){
	with control{
		var _res = {red : null_red, faltan : 0}, i = 0, r = null_red, n = 0
		for(i = array_length(redes) - 1; i >= 0; i--){
			r = redes[i]
			if array_length(r.edificios) = 0 or r.edificios[0].jugador != JUGADOR_IA or r.generacion <= 0 or r.consumo <= 0
				continue
			n = min(IA_BATERIAS_MAX, ceil(r.consumo * IA_BATERIAS_SEGUNDOS * 2 / BATERIA_CAPACIDAD)) - r.bateria_max div BATERIA_CAPACIDAD
			if n > _res.faltan and not ia_fallo_horno(r.edificios[0].a, r.edificios[0].b, IA_POTENCIA + idr_bateria)
				_res = {red : r, faltan : n}
		}
		return _res
	}
}
