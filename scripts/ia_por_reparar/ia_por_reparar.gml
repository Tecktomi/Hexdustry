function ia_por_reparar(a, b){
	with control{
		var _lista = repair_array[JUGADOR_IA]
		var i = 0
		for(i = array_length(_lista) - REPAIR_SIZE; i >= 0; i -= REPAIR_SIZE)
			if _lista[i] = a and _lista[i + 1] = b
				return true
		return false
	}
}