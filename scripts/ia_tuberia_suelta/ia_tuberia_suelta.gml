function ia_tuberia_suelta(a, b){
	with control{
		var _lista = edificios_jugador_index[JUGADOR_IA, id_tuberia_subterranea], i
		var len_lista = array_length(_lista)
		for(i = 0; i < len_lista; i++)
			if _lista[i].link = null_edificio and ia_distancia_celdas(a, b, _lista[i].a, _lista[i].b) <= 4
				return true
		return false
	}
}
