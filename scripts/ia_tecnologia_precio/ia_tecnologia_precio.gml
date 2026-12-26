function ia_tecnologia_precio(index){
	with control{
		var _precio = array_create(0, 0), i
		var len_tecnologia_precio_num = array_length(tecnologia_precio_num[index])
		for(i = 0; i < len_tecnologia_precio_num; i++)
			array_push(_precio, round(tecnologia_precio_num[index, i] * tecnologia_precio_multiplicador))
		return _precio
	}
}
