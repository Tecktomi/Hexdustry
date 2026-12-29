function ia_tecnologia_precio(index){
	with control{
		var _precio = array_create(0, 0), i = 0
		var len = array_length(tecnologia_precio_num[index])
		for(i = 0; i < len; i++)
			array_push(_precio, round(tecnologia_precio_num[index, i] * tecnologia_precio_multiplicador * equipo_tecnologia_precio[JUGADOR_IA]))
		return _precio
	}
}
