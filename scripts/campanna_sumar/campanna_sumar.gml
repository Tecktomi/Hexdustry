function campanna_sumar(_id, _num, _factor = 1){
	var a = 0
	with control
		for(a = array_length(_num) - 1; a >= 0; a--)
			campanna_recursos[_id[a]] += _factor * _num[a]
}
