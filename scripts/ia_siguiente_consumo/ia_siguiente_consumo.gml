function ia_siguiente_consumo(_pos){
	with control{
		var _index = 0
		while _pos >= 0{
			_index = ia_build_queue[_pos][0]
			if _index >= 0 and _index != id_bomba_hidraulica and _index != id_torre_de_alta_tension and ia_consumo[_index] > 0 and not (_index = id_planta_quimica and ia_build_queue[_pos][4] = 1)
				return _pos
			_pos--
		}
		return -1
	}
}
