function ia_reparar(){
	with control{
		var _lista = repair_array[JUGADOR_IA], n = array_length(_lista) div REPAIR_SIZE, _pos, a, b, _index, _dir, _edificio
		if n = 0 or timer - ia_ultimo_ataque < IA_ATAQUE_ESPERA
			return false
		ia_reparar_pos = (ia_reparar_pos + 1) mod n
		_pos = ia_reparar_pos * REPAIR_SIZE
		a = _lista[_pos]
		b = _lista[_pos + 1]
		_index = _lista[_pos + 2]
		_dir = _lista[_pos + 3]
		if (not tag_edificio_construible[_index] and _index != id_tunel_salida) or not check_colision(a, b, _index, _dir) or not ia_permitido(_index, _dir, a, b) or (edificio_bool[# a, b] and edificio_id[# a, b].jugador != JUGADOR_IA){
			array_delete(_lista, _pos, REPAIR_SIZE)
			return true
		}
		if not is_comprable(edificio_precio_id[_index], edificio_precio_num[_index], JUGADOR_IA, false)
			return false
		_edificio = reconstruir(_lista, _pos, false, JUGADOR_IA, false)
		if _edificio = null_edificio
			return false
		ia_red_version++
		return true
	}
}
