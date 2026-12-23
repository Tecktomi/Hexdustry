function ia_en_linea(_lista){
	with control{
		for(var i = 0; i < array_length(_lista); i++)
			if ia_subproducto[_lista[i]] >= 0 and array_length(edificios_jugador_index[JUGADOR_IA, ia_subproducto[_lista[i]]]) > 0
				return true
		return false
	}
}
