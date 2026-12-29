function campanna_produccion(){
	with control{
		var a = 0, b = 0, _num = array_create(0, 0), _produccion = array_create(rss_max, 0)
		for(a = array_length(world_visible) - 1; a >= 0; a--)
			if world_visible[a] = 2{
				_num = campanna_produccion_territorio(a)
				for(b = array_length(_num) - 1; b >= 0; b--)
					_produccion[world_produccion_id[a, b]] += _num[b]
			}
		return _produccion
	}
}
