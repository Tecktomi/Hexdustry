function escape_terreno(_agua){
	with control{
		if escape_grillas[_agua] = -1
			escape_grillas[_agua] = escape_calcular(_agua)
		return escape_grillas[_agua]
	}
}