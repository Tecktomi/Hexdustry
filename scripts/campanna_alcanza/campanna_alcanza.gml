function campanna_alcanza(_id, _num, _factor = 1){
	with control
		for(var a = array_length(_num) - 1; a >= 0; a--)
			if campanna_recursos[_id[a]] < _factor * _num[a]
				return false
	return true
}
