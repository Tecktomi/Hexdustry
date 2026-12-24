function ia_reservar_lineas(_tiles_usados){
	with control{
		var i, j, l, q
		for(i = 0; i < array_length(ia_lineas); i++){
			l = ia_lineas[i]
			for(j = l.pos; j < array_length(l.cola); j++){
				q = l.cola[j]
				if q[0] = id_taladro
					ia_marcar_celdas(get_size(q[2], q[3], q[1], edificio_size[id_taladro]), _tiles_usados, IA_USADO_EMISOR + l.rss)
				else
					_tiles_usados[# q[2], q[3]] = true
			}
		}
	}
}
