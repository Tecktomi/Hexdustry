function ia_tomar_piezas(l){
	with control{
		var _piezas = array_create(0, array_create(0, 0)), i = 0, q = array_create(0, 0)
		var len = array_length(l.cola)
		for(i = l.pos; i < len; i++){
			q = l.cola[i]
			if q[0] = id_taladro{
				if not ia_taladro_util(q, l.rss)
					continue
				array_push(_piezas, q)
				l.hasta = i + 1
				ia_linea_activa = l
				ia_build_queue = _piezas
				return true
			}
			if ia_pieza_hecha(q)
				continue
			if not ia_pieza_posible(q){
				array_resize(l.cola, i)
				break
			}
			array_push(_piezas, q)
		}
		return false
	}
}
