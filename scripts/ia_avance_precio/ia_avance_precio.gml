function ia_avance_precio(_index){
	with control{
		var _ids = edificio_precio_id[_index], _nums = edificio_precio_num[_index], _total = 0, i
		var len_ids = array_length(_ids)
		for(i = 0; i < len_ids; i++)
			_total += min(jugador_recursos[JUGADOR_IA, _ids[i]], _nums[i])
		return _total
	}
}
