function ia_taladros_quedan(l){
	with control{
		var n = 0
		var len_cola = array_length(l.cola)
		for(var i = l.pos; i < len_cola; i++)
			n += (l.cola[i][0] = id_taladro)
		return n
	}
}
