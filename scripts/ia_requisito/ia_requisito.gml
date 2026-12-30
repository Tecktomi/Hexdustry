function ia_requisito(r){
	with control{
		var _falta = -1, i = 0, _lista = array_create(0, null_edificio)
		if r.fabrica = id_taladro_de_explosion
			return ia_en_linea(r.entradas[0]) ? undefined : [-1, -1]
		if r.fabrica = id_ensambladora
			return ia_en_linea([idr_plastico]) ? undefined : [ia_queue_producir, idr_plastico]
		if r.fabrica = id_refineria_de_metales and not ia_en_linea([idr_uranio_bruto])
			return [ia_queue_producir, idr_uranio_bruto]
		if r.fabrica = id_planta_de_enriquecimiento
			return array_length(edificios_jugador_index[JUGADOR_IA, id_refineria_de_metales]) > 0 ? undefined : [-1, -1]
		if r.fabrica = id_silo_de_misiles
			return (array_length(edificios_jugador_index[JUGADOR_IA, id_planta_de_enriquecimiento]) > 0 or (array_length(edificios_jugador_index[JUGADOR_IA, id_refineria_de_metales]) > 0 and ia_orden_fallos[ia_queue_mejorar * 100 + IA_MEJORAR_ENRIQUECER] >= IA_FALLOS_RENDIRSE)) ? undefined : [-1, -1]
		if r.liquido != idl_acido
			return undefined
		if r.rss = idr_bateria and ia_nuclear and ia_orden_fallos[ia_queue_mejorar * 100 + IA_MEJORAR_REFINAR] < IA_FALLOS_RENDIRSE
			return [-1, -1]
		if array_length(ia_plantas(0)) = 0{
			if ia_en_linea([idr_azufre]) or (array_length(ia_vetas[idr_piedra_sulfatada]) > 0 and ia_orden_fallos[ia_queue_mejorar * 100 + IA_MEJORAR_ACIDO] < IA_ACIDO_INTENTOS)
				return [ia_queue_mejorar, IA_MEJORAR_ACIDO]
			_falta = idr_azufre
		}
		else if ia_subproducto[r.entradas[0][0]] >= 0 and not ia_en_linea(r.entradas[0])
			_falta = r.entradas[0][0]
		if _falta < 0
			return undefined
		#region Mezclarlo en una refinería que solo haga plástico
			_lista = edificios_jugador_index[JUGADOR_IA, id_refineria_de_petroleo]
			for(i = array_length(_lista) - 1; i >= 0; i--)
				if _lista[i].select = REFINERIA_PLASTICO and array_length(_lista[i].outputs) > 0
					return [ia_queue_mejorar, IA_MEJORAR_MEZCLA + (_falta = idr_azufre)]
		#endregion
		return ia_hay_deposito ? [ia_queue_producir, idr_plastico] : [-1, -1]
	}
}
