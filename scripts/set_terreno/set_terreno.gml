function set_terreno(a, b, index){
	with control{
		var terreno_prev = terreno[# a, b], bmod = b & 1, aa = 0, bb = 0, i = 0
		var c = 0, d = 0, _len = 0, _sombra = 0, j = 0, _aa = 0, _bb = 0, _cerca = array_create(0, 0)
		if terreno_prev != index{
			if terreno_prev = idt_agua_salada or terreno_prev = idt_lava
				ds_grid_add(tile_animado_chunk, floor(a / CHUNK_WIDTH), floor(b / CHUNK_HEIGHT), -1)
			if index = idt_agua_salada or index = idt_lava
				ds_grid_add(tile_animado_chunk, floor(a / CHUNK_WIDTH), floor(b / CHUNK_HEIGHT), 1)
			if terreno_liquido[terreno_prev] and not terreno_liquido[index]{
				for(i = 0; i < 6; i++){
					aa = a + DESFACE_A[bmod, i]
					bb = b + DESFACE_B[bmod, i]
					if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize
						continue
					if terreno[# aa, bb] = idt_agua_salada{
						ds_grid_add(terreno_pared_index, aa, bb, 1 << ((i + 3) mod 6))
						update_background(aa, bb)
					}
				}
			}
			else if terreno_liquido[index] and not terreno_liquido[terreno_prev]{
				for(i = 0; i < 6; i++){
					aa = a + DESFACE_A[bmod, i]
					bb = b + DESFACE_B[bmod, i]
					if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize
						continue
					if terreno[# aa, bb] = idt_agua_salada{
						ds_grid_add(terreno_pared_index, aa, bb, -1 << ((i + 3) mod 6))
						update_background(aa, bb)
					}
				}
			}
			if terreno_pared[terreno_prev] and not terreno_pared[index]{
				for(i = 0; i < 3; i++){
					aa = a + DESFACE_A[bmod, i]
					bb = b + DESFACE_B[bmod, i]
					if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize
						continue
					if terreno_pared[terreno[# aa, bb]]
						ds_grid_add(terreno_pared_index, aa, bb, -(1 << (2 - i)))
				}
			}
			else if terreno_pared[index] and not terreno_pared[terreno_prev]{
				for(i = 0; i < 3; i++){
					aa = a + DESFACE_A[bmod, i]
					bb = b + DESFACE_B[bmod, i]
					if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize
						continue
					if terreno_pared[terreno[# aa, bb]]
						ds_grid_add(terreno_pared_index, aa, bb, 1 << (2 - i))
				}
			}
			ds_grid_set(terreno, a, b, real(index))
			//Post cambio
			if terreno_pared[index]{
				for(i = 0; i < 3; i++){
					aa = a + DESFACE_A[bmod, i + 3]
					bb = b + DESFACE_B[bmod, i + 3]
					if aa < 0 or aa >= xsize or bb >= ysize or terreno_pared[terreno[# aa, bb]]
						c += 1 << (2 - i)
				}
				ds_grid_set(terreno_pared_index, a, b, c)
			}
			if not terreno_caminable[index]{
				ds_grid_set(ore, a, b, -1)
				ds_grid_set(ore_amount, a, b, 0)
			}
			if index = idt_agua_salada{
				for(i = 0; i < 6; i++){
					aa = a + DESFACE_A[bmod, i]
					bb = b + DESFACE_B[bmod, i]
					if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize
						continue
					if not terreno_liquido[terreno[# aa, bb]]
						d += 1 << i
				}
				ds_grid_set(terreno_pared_index, a, b, d)
			}
			#region Sombra de las paredes cercanas
				if terreno_pared[terreno_prev] != terreno_pared[index]{
					_cerca = get_size(a, b, 0, 5)
					_len = array_length(_cerca)
					for(j = 0; j < _len; j += 2){
						aa = _cerca[j]
						bb = _cerca[j + 1]
						if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize
							continue
						_sombra = terreno_pared[terreno[# aa, bb]] ? 63 : 0
						for(i = 0; i < 6 and _sombra > 0; i++){
							_aa = aa + DESFACE_A[bb & 1, i]
							_bb = bb + DESFACE_B[bb & 1, i]
							if _aa >= 0 and _bb >= 0 and _aa < xsize and _bb < ysize and not terreno_pared[terreno[# _aa, _bb]]
								_sombra = 0
						}
						pared_sombra[# aa, bb] = _sombra
						update_background(aa, bb)
					}
					for(j = 0; j < _len; j += 2){
						aa = _cerca[j]
						bb = _cerca[j + 1]
						if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or not terreno_pared[terreno[# aa, bb]] or pared_sombra[# aa, bb] = 63
							continue
						_sombra = 0
						for(i = 0; i < 6; i++){
							_aa = aa + DESFACE_A[bb & 1, i]
							_bb = bb + DESFACE_B[bb & 1, i]
							if _aa >= 0 and _bb >= 0 and _aa < xsize and _bb < ysize and pared_sombra[# _aa, _bb] = 63
								_sombra += 1 << i
						}
						pared_sombra[# aa, bb] = _sombra
					}
				}
			#endregion
			update_background(a, b)
		}
	}
}