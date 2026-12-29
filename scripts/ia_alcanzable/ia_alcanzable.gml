function ia_alcanzable(_ids, _nums){
	with control{
		var i = 0
		for(i = array_length(_ids) - 1; i >= 0; i--)
			if jugador_recursos[JUGADOR_IA, _ids[i]] < _nums[i] and ia_ritmo[_ids[i]] <= 0
				return false
		return true
	}
}
