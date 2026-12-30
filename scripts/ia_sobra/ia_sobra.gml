function ia_sobra(_ids, _nums, _reserva){
	with control{
		var i = 0
		for(i = array_length(_ids) - 1; i >= 0; i--)
			if _nums[i] > 0 and _reserva[_ids[i]] > 0 and jugador_recursos[JUGADOR_IA, _ids[i]] - _nums[i] < _reserva[_ids[i]]
				return false
		return true
	}
}
