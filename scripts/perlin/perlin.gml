function perlin(xsize, ysize, octava = 3, xw = 2, yh = 2){
	var chunkx = ceil(xsize / xw) + 1, chunky = ceil(ysize / yh) + 1
	//MASK
	var mask = ds_grid_create(chunkx, chunky), a = 0, b = 0, aa = 0
	var temp_octava = -1, grid = -1, bb = 0, xe = 0, ye = 0, mask0 = 0, mask1 = 0, mask2 = 0, mask3 = 0, dv = 0, v = 0, c = 0, d = 0
	for(a = 0; a < chunkx; a++)
		for(b = 0; b < chunky; b++)
			mask[# a, b] = irandom(1)
	if octava > 0{
		temp_octava = perlin(chunkx, chunky, octava - 1, xw, yh)
		ds_grid_multiply_region(temp_octava, 0, 0, chunkx - 1, chunky - 1, 0.25)
		ds_grid_add_grid_region(mask, temp_octava, 0, 0, chunkx, chunky, 0, 0)
		ds_grid_destroy(temp_octava)
	}
	chunkx -= 1
	chunky -= 1
	//OUTPUT
	grid = ds_grid_create(xsize, ysize)
	for(a = 0; a < chunkx; a++){
		aa = a * xw
		xe = min(xw, xsize - aa)
		for(b = 0; b < chunky; b++){
			bb = b * yh
			ye = min(yh, ysize - bb)
			mask0 = mask[# a, b]
			mask1 = mask[# a + 1, b]
			mask2 = mask[# a, b + 1]
			mask3 = mask[# a + 1, b + 1]
			dv = mask1 + mask3 - mask0 - mask2
			for(d = 0; d < ye; d++){
				v = (yh - d) * (mask0 + mask1) + d * (mask2 + mask3) + xw * (mask0 + mask2)
				for(c = 0; c < xe; c++){
					grid[# aa + c, bb + d] = v
					v += dv
				}
			}
		}
	}
	ds_grid_destroy(mask)
	return grid
}