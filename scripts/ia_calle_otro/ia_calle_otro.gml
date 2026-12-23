function ia_calle_otro(k, nodo){
	with control{
		var base = k div 2
		if base != nodo
			return base
		return (k mod 2 = 0) ? base + 1 : base + chunk_xsize + 1
	}
}
