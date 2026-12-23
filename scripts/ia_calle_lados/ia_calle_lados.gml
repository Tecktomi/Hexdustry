function ia_calle_lados(c){
	with control{
		var nx = chunk_xsize + 1, x0 = c mod chunk_xsize, y0 = c div chunk_xsize
		return [2 * (x0 + y0 * nx), 2 * (x0 + (y0 + 1) * nx), 2 * (x0 + y0 * nx) + 1, 2 * (x0 + 1 + y0 * nx) + 1]
	}
}
