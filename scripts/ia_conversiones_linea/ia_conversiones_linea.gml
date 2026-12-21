function ia_conversiones_linea(a, b, rss){
	with control{
		var _cola = [], i, e, _pos, _conversion
		for(i = xsize * ysize; i > 0; i--){
			if a < 0 or b < 0 or a >= xsize or b >= ysize or not edificio_bool[# a, b] or ia_grid_camino[# a, b] & (1 << rss)
				break
			e = edificio_id[# a, b]
			if e.index = id_enrutador{
				_conversion = ia_conversiones[$ string(a + b * xsize)]
				if is_undefined(_conversion)
					break
				_cola = array_concat(_cola, _conversion.cola)
				a = _conversion.sigue_a
				b = _conversion.sigue_b
				continue
			}
			if not tag_edificio_cinta[e.index] and e.index != id_selector and not tag_edificio_tunel[e.index]
				break
			_pos = ia_avanzar(e)
			a = _pos[0]
			b = _pos[1]
		}
		return _cola
	}
}
