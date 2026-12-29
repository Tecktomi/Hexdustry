function campanna_mejora_costo(territorio){
	with control{
		var _num = array_create(array_length(world_produccion_num[territorio]), 0)
		var a = 0
		for(a = array_length(_num) - 1; a >= 0; a--)
			_num[a] = world_produccion_num[territorio, a] * CAMPANNA_MEJORA_COSTO * (world_mejora[territorio] + 1)
		return _num
	}
}
