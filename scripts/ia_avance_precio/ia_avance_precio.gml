function ia_avance_precio(_index){
	with control{
		var _ids = edificio_precio_id[_index], _nums = equipo_precio_num[JUGADOR_IA][_index], _total = 0, i = 0
		var len = array_length(_ids)
		for(i = 0; i < len; i++)
			_total += min(jugador_recursos[JUGADOR_IA, _ids[i]], _nums[i])
		return _total
	}
}
