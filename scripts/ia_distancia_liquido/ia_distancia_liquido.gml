function ia_distancia_liquido(_grid, _cola){
	with control{
		var a = 0, b = 0, c = 0, d = 0, i = 0, aa = 0, bb = 0
		for(c = 0; c < array_length(_cola); c += 2){
			a = _cola[c]
			b = _cola[c + 1]
			d = _grid[# a, b] + 1
			if d > IA_AGUA_MAX
				break
			if d = 1 and ds_grid_get_max(_grid, max(0, a - 1), max(0, b - 2), min(xsize - 1, a + 1), min(ysize - 1, b + 2)) = 0
				continue
			for(i = 0; i < 6; i++){
				aa = a + DESFACE_A[b & 1, i]
				bb = b + DESFACE_B[b & 1, i]
				if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or _grid[# aa, bb] <= d or terreno_pared[terreno[# aa, bb]]
					continue
				_grid[# aa, bb] = d
				array_push(_cola, aa, bb)
			}
		}
	}
}
