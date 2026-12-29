function contar_vecinos(_origen, _destino){
	with control{
		var b = 0, bb = 0, c = 0, i = 0
		ds_grid_clear(_destino, 0)
		for(b = 0; b < ysize; b++)
			for(i = 0; i < 6; i++){
				bb = b + DESFACE_B[b & 1, i]
				if bb < 0 or bb >= ysize
					continue
				c = DESFACE_A[b & 1, i]
				ds_grid_add_grid_region(_destino, _origen, max(0, -c), b, xsize - 1 - max(0, c), b, max(0, c), bb)
			}
	}
}
