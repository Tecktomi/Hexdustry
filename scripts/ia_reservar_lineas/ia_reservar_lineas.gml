function ia_reservar_lineas(_tiles_usados){
	with control{
		var i = 0, j = 0, l = null_linea, q = array_create(0, 0)
		var len = array_length(ia_lineas)
		var len_2 = 0
		for(i = 0; i < len; i++){
			l = ia_lineas[i]
			if l.pos < l.tronco and edificio_bool[# l.fa, l.fb] and tag_edificio_cinta[edificio_id[# l.fa, l.fb].index]
				_tiles_usados[# l.fa, l.fb] = true
			len_2 = array_length(l.cola)
			for(j = l.pos; j < len_2; j++){
				q = l.cola[j]
				if q[0] = id_taladro
					ia_marcar_celdas(get_size(q[2], q[3], q[1], edificio_size[id_taladro]), _tiles_usados, IA_USADO_EMISOR + l.rss)
				else
					_tiles_usados[# q[2], q[3]] = true
			}
		}
	}
}
