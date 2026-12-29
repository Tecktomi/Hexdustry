function ia_celdas_mena(a, b, _marca = ia_nueva_marca()){
	with control{
		var o = ore[# a, b], c = [a, b], i = 0, j = 0, aa = 0, bb = 0
		ia_visitas[# a, b] = _marca
		for(i = 0; i < array_length(c); i += 2)
			for(j = 0; j < 6; j++){
				aa = c[i] + DESFACE_A[c[i + 1] & 1, j]
				bb = c[i + 1] + DESFACE_B[c[i + 1] & 1, j]
				if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or ore[# aa, bb] != o or ia_visitas[# aa, bb] = _marca or ia_grid_real[# aa, bb] >= IA_PUENTE_DISTANCIA
					continue
				ia_visitas[# aa, bb] = _marca
				array_push(c, aa, bb)
			}
		return c
	}
}
