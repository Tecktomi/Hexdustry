function ia_eje_cruzable(a, b, _tiles_usados){
	with control{
		var v = ia_eje_cruce[# a, b], e
		if v = IA_EJE_PENDIENTE{
			v = -1
			if edificio_bool[# a, b]{
				e = edificio_id[# a, b]
				if tag_edificio_cinta[e.index] and ia_cruzable(a, b, (e.dir + 1) mod 6, _tiles_usados)
					v = e.dir mod 3
			}
			ia_eje_cruce[# a, b] = v
		}
		return v
	}
}
