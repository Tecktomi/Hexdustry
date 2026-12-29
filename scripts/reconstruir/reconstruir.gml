function reconstruir(_repair_array, pos, manual = false, _jugador = control.jugador, _cheat = control.cheat){
	with control{
		var a = _repair_array[pos], b = _repair_array[pos + 1], _index = _repair_array[pos + 2], _dir = _repair_array[pos + 3]
		var _mode = _repair_array[pos + 4], _select = _repair_array[pos + 5], _liquido = _repair_array[pos + 6]
		var _liquidos = liquido_choose_array, _liquido_choose = liquido_choose
		var edificio = null_edificio
		liquido_choose_array = (_liquido = -1) ? array_create(0, 0) : [_liquido, _liquido]
		liquido_choose = 0
		edificio = construir(_index, _dir, a, b, manual, _cheat, _jugador)
		liquido_choose_array = _liquidos
		liquido_choose = _liquido_choose
		if tag_edificio_seteable[_index]
			set_edificio(_mode, _select, edificio, manual)
		return edificio
	}
}