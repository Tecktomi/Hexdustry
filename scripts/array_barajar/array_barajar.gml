function array_barajar(arreglo){
	var l = array_length(arreglo), r = array_create(l), i = 0, j = 0, k = 0
	array_copy(r, 0, arreglo, 0, l)
	for(i = l - 1; i > 0; i--){
		j = irandom(i)
		k = r[i]
		r[i] = r[j]
		r[j] = k
	}
	return r
}