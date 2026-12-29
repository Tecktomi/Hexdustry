function clear_olas(_indices = true){
	with control{
		var a = 0, b = 0, bmod = 0, c = 0, i = 0, j = 0, k = 0, t = 0, aa = 0, bb = 0, chunk_b = 0, prev_back = ds_grid_create(xsize, ysize), paredes = array_create(0, 0)
		if _indices{
			ds_grid_clear(terreno_pared_index, 0)
			ds_grid_clear(pared_sombra, 0)
		}
		ds_grid_clear(background_bool, false)
		ds_grid_clear(tile_animado_chunk, 0)
		ds_grid_clear(prev_back, true)
		for(b = 0; b < ysize; b++){
			bmod = b & 1
			chunk_b = floor(b / CHUNK_HEIGHT)
			a = 0
			while a < xsize and ds_grid_value_exists(terreno, a, b, xsize - 1, b, idt_agua_salada){
				a = ds_grid_value_x(terreno, a, b, xsize - 1, b, idt_agua_salada)
				if _indices{
					c = 0
					for(i = 0; i < 6; i++){
						aa = a + DESFACE_A[bmod, i]
						bb = b + DESFACE_B[bmod, i]
						if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize
							continue
						if not terreno_liquido[terreno[# aa, bb]]
							c += 1 << i
					}
					terreno_pared_index[# a, b] = c
				}
				tile_animado_chunk[# floor(a / CHUNK_WIDTH), chunk_b]++
				a++
			}
			for(k = _indices ? array_length(terreno_paredes) - 1 : -1; k >= 0; k--){
				t = terreno_paredes[k]
				a = 0
				while a < xsize and ds_grid_value_exists(terreno, a, b, xsize - 1, b, t){
					a = ds_grid_value_x(terreno, a, b, xsize - 1, b, t)
					c = 0
					for(i = 3; i < 6; i++){
						aa = a + DESFACE_A[bmod, i]
						bb = b + DESFACE_B[bmod, i]
						if aa < 0 or aa >= xsize or bb >= ysize
							continue
						if not terreno_pared[terreno[# aa, bb]]
							c += 1 << (5 - i)
					}
					terreno_pared_index[# a, b] = 7 - c
					array_push(paredes, a, b)
					prev_back[# a, b] = false
					for(i = 0; i < 6; i++){
						aa = a + DESFACE_A[bmod, i]
						bb = b + DESFACE_B[bmod, i]
						if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize
							continue
						if not terreno_pared[terreno[# aa, bb]]{
							prev_back[# a, b] = true
							break
						}
					}
					a++
				}
			}
			a = 0
			while a < xsize and ds_grid_value_exists(terreno, a, b, xsize - 1, b, idt_lava){
				a = ds_grid_value_x(terreno, a, b, xsize - 1, b, idt_lava)
				tile_animado_chunk[# floor(a / CHUNK_WIDTH), chunk_b]++
				a++
			}
		}
		for(k = 0; k < ore_max; k++)
			for(b = 0; b < ysize; b++){
				a = 0
				while a < xsize and ds_grid_value_exists(ore, a, b, xsize - 1, b, k){
					a = ds_grid_value_x(ore, a, b, xsize - 1, b, k)
					if not terreno_caminable[terreno[# a, b]]{
						ore[# a, b] = -1
						ore_amount[# a, b] = 0
					}
					a++
				}
			}
		for(j = array_length(paredes) - 2; j >= 0; j -= 2){
			a = paredes[j]
			b = paredes[j + 1]
			bmod = b & 1
			if not prev_back[# a, b]
				pared_sombra[# a, b] = 63
			else for(i = 0; i < 6; i++){
				aa = a + DESFACE_A[bmod, i]
				bb = b + DESFACE_B[bmod, i]
				if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize
					continue
				if not prev_back[# aa, bb]
					pared_sombra[# a, b] += 1 << i
			}
		}
		ds_grid_destroy(prev_back)
	}
}