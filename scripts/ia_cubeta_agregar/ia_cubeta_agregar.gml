function ia_cubeta_agregar(_cubetas, _dis, a, b){
	while array_length(_cubetas) <= _dis
		array_push(_cubetas, 0)
	if not is_array(_cubetas[_dis])
		_cubetas[_dis] = array_create(0, 0)
	array_push(_cubetas[_dis], a, b)
}
