function ia_siguiente_consumo(_pos){
	with control{
		var _index
		while _pos >= 0{
			_index = ia_build_queue[_pos][0]
			if _index >= 0 and _index != id_bomba_hidraulica and edificio_energia_consumo[_index] > 0
				return _pos
			_pos--
		}
		return -1
	}
}
