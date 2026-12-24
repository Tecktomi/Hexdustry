function ia_cruces_plan(_inicio, _tiles_usados){
	with control{
		var i, j, p, q, r, c
		ds_grid_clear(ia_eje_plan, -1)
		for(i = _inicio + 1; i < array_length(ia_build_queue) - 1; i++){
			p = ia_build_queue[i - 1]
			q = ia_build_queue[i]
			r = ia_build_queue[i + 1]
			if min(p[0], q[0], r[0]) < 0 or not tag_edificio_cinta[p[0]] or not tag_edificio_cinta[q[0]] or not tag_edificio_cinta[r[0]] or p[1] != q[1] or tag_edificio_cinta_reforzada[q[0]] or ia_contacto_ajeno(q[2], q[3], -1, _tiles_usados)
				continue
			c = next_to(p[2], p[3], p[1])
			if c[0] != q[2] or c[1] != q[3]
				continue
			c = next_to(q[2], q[3], q[1])
			if c[0] = r[2] and c[1] = r[3]
				ia_eje_plan[# q[2], q[3]] = q[1] mod 3
		}
		for(i = _inicio; i < array_length(ia_build_queue); i++){
			q = ia_build_queue[i]
			if q[0] != id_cruce
				continue
			ia_eje_plan[# q[2], q[3]] = -1
			for(j = 0; j < 6; j++){
				c = next_to(q[2], q[3], j)
				if c[0] >= 0 and c[1] >= 0 and c[0] < xsize and c[1] < ysize
					ia_eje_plan[# c[0], c[1]] = -1
			}
		}
	}
}
