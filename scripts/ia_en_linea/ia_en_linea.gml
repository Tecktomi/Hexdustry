function ia_en_linea(_lista){
	with control{
		var len_lista = array_length(_lista)
		for(var i = 0; i < len_lista; i++)
			if ia_subproducto[_lista[i]] >= 0 and array_length(edificios_jugador_index[JUGADOR_IA, ia_subproducto[_lista[i]]]) > 0
				return true
		return false
	}
}
