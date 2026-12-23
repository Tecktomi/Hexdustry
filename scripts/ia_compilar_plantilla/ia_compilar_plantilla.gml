function ia_compilar_plantilla(p){
	with control{
		var _puertos = [], _fin = is_undefined(p.salida) ? [p.toma[2], p.toma[3]] : [p.salida.xa, p.salida.xb], i, j, c, e, r, v, _xy, _clave
		p.solido = [[], []]
		p.paso = [[], []]
		p.borde = [[], []]
		p.puntos = [[], []]
		p.fin = [[], []]
		p.caja = [0, 0, 0, 0]
		p.radio = 0
		for(i = 0; i < array_length(p.entradas); i++){
			array_push(_puertos, p.entradas[i].qa, p.entradas[i].qb)
			p.radio += ia_distancia_celdas(20 + p.entradas[i].qa, 20 + p.entradas[i].qb, 20 + p.horno[2], 20 + p.horno[3])
		}
		p.radio += ia_distancia_celdas(20 + _fin[0], 20 + _fin[1], 20 + p.horno[2], 20 + p.horno[3])
		for(r = 0; r < 2; r++){
			for(i = 0; i < array_length(p.edificios); i++){
				e = p.edificios[i]
				c = ia_plantilla_celda(e[2], e[3], 0, r)
				v = get_size(c[0], c[1], e[1], edificio_size[e[0]])
				for(j = 0; j < array_length(v); j += 2)
					array_push(tag_edificio_solido[e[0]] ? p.solido[r] : p.paso[r], v[j], v[j + 1] - r)
			}
			_xy = abtoxy(8, 8 + r)
			for(i = 0; i < array_length(_puertos); i += 2){
				c = ia_plantilla_celda(_puertos[i], _puertos[i + 1], 0, r)
				array_push(p.paso[r], c[0], c[1] - r)
				v = abtoxy(8 + c[0], 8 + c[1])
				array_push(p.puntos[r], v[0] - _xy[0], v[1] - _xy[1])
			}
			c = ia_plantilla_celda(_fin[0], _fin[1], 0, r)
			p.fin[r] = [c[0], c[1] - r]
			if not is_undefined(p.salida)
				array_push(p.paso[r], c[0], c[1] - r)
			for(i = 0; i < array_length(p.anillo); i++){
				c = ia_plantilla_celda(p.anillo[i] mod 1000 - 100, p.anillo[i] div 1000 - 100, 0, r)
				array_push(p.borde[r], c[0], c[1] - r)
			}
			c = array_concat(p.solido[r], p.paso[r], p.borde[r])
			for(i = 0; i < array_length(c); i += 2){
				p.caja[0] = max(p.caja[0], -c[i])
				p.caja[1] = max(p.caja[1], -c[i + 1])
				p.caja[2] = max(p.caja[2], c[i])
				p.caja[3] = max(p.caja[3], c[i + 1])
			}
		}
		_clave = string([p.solido, p.borde, p.caja])
		p.grupo = array_get_index(ia_huellas, _clave)
		if p.grupo < 0{
			p.grupo = array_length(ia_huellas)
			array_push(ia_huellas, _clave)
		}
		return p
	}
}
