function ia_demandar(_demanda, _ids, _nums){
	with control{
		var i, _falta = false
		for(i = 0; i < array_length(_ids); i++)
			if jugador_recursos[JUGADOR_IA, _ids[i]] < _nums[i]{
				_demanda[@ _ids[i]] = IA_DEMANDA_PESO
				_falta = true
			}
		return _falta
	}
}
