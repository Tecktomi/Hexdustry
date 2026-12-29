function ia_fin_linea(e){
	with control{
		var p = array_create(0, 0)
		repeat(xsize + ysize){
			if not tag_edificio_cinta[e.index] and not tag_edificio_tunel[e.index] and not ia_pegado(e)
				return e
			p = ia_avanzar(e)
			if p[0] < 0 or p[1] < 0 or p[0] >= xsize or p[1] >= ysize or not edificio_bool[# p[0], p[1]]
				break
			e = edificio_id[# p[0], p[1]]
		}
		return null_edificio
	}
}
