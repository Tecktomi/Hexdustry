function ia_comparar(p, q){
	var len_p = array_length(p)
	for(var i = 0; i < len_p; i++)
		if p[i] != q[i]
			return sign(p[i] - q[i])
	return 0
}
