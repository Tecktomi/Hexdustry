function campanna_produccion_territorio(territorio){
	with control{
		var _num = array_concat(array_create(0, 0), world_produccion_num[territorio])
		if array_length(_num) > 0
			_num[0] += world_mejora[territorio]
		return _num
	}
}
