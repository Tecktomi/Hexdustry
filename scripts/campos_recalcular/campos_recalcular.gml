function campos_recalcular(){
	with control{
		campo_descartar()
		var len_campos = array_length(campos)
		for(var i = 0; i < len_campos; i++)
			campo_calcular(campos[i])
	}
}