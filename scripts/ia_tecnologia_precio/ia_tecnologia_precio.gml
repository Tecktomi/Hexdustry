function ia_tecnologia_precio(index){
	with control{
		var _precio = [], i
		for(i = 0; i < array_length(tecnologia_precio_num[index]); i++)
			array_push(_precio, round(tecnologia_precio_num[index, i] * tecnologia_precio_multiplicador))
		return _precio
	}
}
