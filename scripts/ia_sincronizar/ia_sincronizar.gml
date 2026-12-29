function ia_sincronizar(){
	with control{
		var i = 0, j = 0, r = null_red, _lista = array_create(0, null_edificio)
		#region Ordenar igual los edificios en todos los equipos
			for(i = 0; i < edificio_max; i++){
				_lista = edificios_jugador_index[JUGADOR_IA, i]
				array_sort(_lista, function(p, q){
					return p.punteros[ptre_jugador] - q.punteros[ptre_jugador]
				})
				for(j = array_length(_lista) - 1; j >= 0; j--)
					_lista[j].punteros[ptre_jugador_index] = j
			}
		#endregion
		#region Ordenar igual las redes eléctricas en todos los equipos
			for(i = array_length(redes) - 1; i >= 0; i--){
				r = redes[i]
				array_sort(r.edificios, function(p, q){
					return p.punteros[ptre_total] - q.punteros[ptre_total]
				})
				for(j = array_length(r.edificios) - 1; j >= 0; j--)
					r.edificios[j].punteros[ptre_red] = j
			}
			array_sort(redes, function(p, q){
				return p.edificios[0].punteros[ptre_total] - q.edificios[0].punteros[ptre_total]
			})
			for(i = array_length(redes) - 1; i >= 0; i--)
				redes[i].punteros[0] = i
		#endregion
		if ia_fallos_version != ia_red_version
			ia_fallos = array_create(0, 0)
		if ia_pegado_fallo = ia_red_version
			ia_pegado_fallo++
		ia_fallos_version = ++ia_red_version
		ia_plan = undefined
		ia_reintentos = 0
		ia_espera = 0
		ia_reparar_pos = 0
		ia_sin_energia = undefined
		ia_analizar_mapa()
	}
}
