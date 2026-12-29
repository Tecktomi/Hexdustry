function is_comprable(precio_id, precio_num, _jugador = jugador, _cheat = cheat){
	with control{
		var len = 0, a = 0
		if _cheat
			return true
		len = array_length(precio_id)
		for(a = 0; a < len; a++)
			if jugador_recursos[_jugador, precio_id[a]] < precio_num[a]
				return false
		return true
	}
}