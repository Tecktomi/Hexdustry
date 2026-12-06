function clear_olas(){
	with control{
		var a, b, bmod, temp_terreno, c, i, aa, bb, chunk_b, prev_back = ds_grid_create(xsize, ysize)
		ds_grid_clear(terreno_pared_index, 0)
		ds_grid_clear(background_bool, false)
		ds_grid_clear(tile_animado_chunk, 0)
		ds_grid_clear(pared_sombra, 0)
		ds_grid_clear(prev_back, true)
		for(b = 0; b < ysize; b++){
			bmod = b & 1
			chunk_b = floor(b / CHUNK_HEIGHT)
			for(a = 0; a < xsize; a++){
				temp_terreno = terreno[# a, b]
				//Olas en Agua Salada
				if temp_terreno = idt_agua_salada{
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
					tile_animado_chunk[# floor(a / CHUNK_WIDTH), chunk_b]++
				}
				//Paredes
				else if terreno_pared[temp_terreno]{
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
				}
				else if temp_terreno = idt_lava
					tile_animado_chunk[# floor(a / CHUNK_WIDTH), chunk_b]++
				//Borrar ores
				if not terreno_caminable[temp_terreno]{
					ore[# a, b] = -1
					ore_amount[# a, b] = 0
				}
				//Sombra paredes
				if terreno_pared[temp_terreno]{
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
				}
			}
		}
		for(b = 0; b < ysize; b++){
			bmod = b & 1
			chunk_b = floor(b / CHUNK_HEIGHT)
			for(a = 0; a < xsize; a++){
				if terreno_pared[terreno[# a, b]]{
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
			}
		}
	}
}