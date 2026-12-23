function ia_taladros_quedan(l){
	with control{
		var n = 0
		for(var i = l.pos; i < array_length(l.cola); i++)
			n += (l.cola[i][0] = id_taladro)
		return n
	}
}
