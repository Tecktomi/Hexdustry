function ia_sumar_precio(r, index, _veces){
	with control{
		var i, k
		var len_edificio_precio_id = array_length(edificio_precio_id[index])
		for(i = 0; i < len_edificio_precio_id; i++){
			if ia_etapa_rss[edificio_precio_id[index, i]] < 1
				continue
			k = array_get_index(r.previo_id, edificio_precio_id[index, i])
			if k < 0{
				k = array_length(r.previo_id)
				array_push(r.previo_id, edificio_precio_id[index, i])
				array_push(r.previo_num, 0)
			}
			r.previo_num[k] += _veces * edificio_precio_num[index, i]
		}
	}
}
