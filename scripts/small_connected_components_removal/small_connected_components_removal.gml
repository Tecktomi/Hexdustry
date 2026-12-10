function small_connected_components_removal(target = idt_agua_salada_profunda, set = idt_pasto, size = 25){
	with control{
		var visitado = usable_grid_bool, cola = array_create(2 * xsize * ysize, 0), b, bmod, a, j, fin, aa, bb, c, aaa, bbb
		ds_grid_clear(visitado, false)
		for(b = 0; b < ysize; b++){
			for(a = 0; a < xsize; a++){
				if not visitado[# a, b] and terreno[# a, b] = target{
					visitado[# a, b] = true
					cola[0] = a
					cola[1] = b
					fin = 2
					for(j = 0; j < fin; j += 2){
						aa = cola[j]
						bb = cola[j + 1]
						bmod = bb & 1
						for(c = 0; c < 6; c++){
							aaa = aa + DESFACE_A[bmod, c]
							bbb = bb + DESFACE_B[bmod, c]
							if aaa < 0 or bbb < 0 or aaa >= xsize or bbb >= ysize
								continue
							if not visitado[# aaa, bbb]{
								visitado[# aaa, bbb] = true
								if terreno[# aaa, bbb] = target{
									cola[fin++] = aaa
									cola[fin++] = bbb
								}
							}
						}
					}
					if fin < 2 * size
						for(j = 0; j < fin; j += 2)
							terreno[# cola[j], cola[j + 1]] = set
				}
				visitado[# a, b] = true
			}
		}
	}
}