function ia_comparar(p, q){
	var len = array_length(p)
	var i = 0
	for(i = 0; i < len; i++)
		if p[i] != q[i]
			return sign(p[i] - q[i])
	return 0
}
