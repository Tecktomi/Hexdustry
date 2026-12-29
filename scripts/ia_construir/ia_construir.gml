function ia_construir(index, dir, a, b, _liquido){
	with control{
		var _liquidos = liquido_choose_array, _elegido = liquido_choose, e = null_edificio
		liquido_choose_array = [_liquido, _liquido]
		liquido_choose = 0
		e = construir(index, dir, a, b,, false, JUGADOR_IA)
		liquido_choose_array = _liquidos
		liquido_choose = _elegido
		return e
	}
}
