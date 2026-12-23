function ia_avance_precio(_index){
	with control{
		var _ids = edificio_precio_id[_index], _nums = edificio_precio_num[_index], _total = 0, i
		for(i = 0; i < array_length(_ids); i++)
			_total += min(jugador_recursos[JUGADOR_IA, _ids[i]], _nums[i])
		return _total
	}
}
