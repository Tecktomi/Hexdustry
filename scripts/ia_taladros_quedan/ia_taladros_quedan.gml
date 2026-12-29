function ia_taladros_quedan(l){
	with control{
		var n = 0
		var len = array_length(l.cola)
		var i = 0
		for(i = l.pos; i < len; i++)
			n += (l.cola[i][0] = id_taladro)
		return n
	}
}
