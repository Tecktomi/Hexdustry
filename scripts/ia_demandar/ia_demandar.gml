function ia_demandar(_demanda, _ids, _nums){
	with control{
		var i = 0, _falta = false
		var len = array_length(_ids)
		for(i = 0; i < len; i++)
			if jugador_recursos[JUGADOR_IA, _ids[i]] < _nums[i]{
				_demanda[@ _ids[i]] = IA_DEMANDA_PESO
				_falta = true
			}
		return _falta
	}
}
