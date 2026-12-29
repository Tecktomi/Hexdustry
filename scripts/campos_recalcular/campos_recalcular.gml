function campos_recalcular(){
	with control{
		var len = 0, i = 0
		campo_descartar()
		len = array_length(campos)
		for(i = 0; i < len; i++)
			campo_calcular(campos[i])
	}
}