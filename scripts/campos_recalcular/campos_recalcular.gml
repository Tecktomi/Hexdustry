function campos_recalcular(){
	with control{
		campo_descartar()
		for(var _i = 0; _i < array_length(campos); _i++)
			campo_calcular(campos[_i])
	}
}