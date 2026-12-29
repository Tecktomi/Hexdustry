function ia_plantas(_modo){
	with control{
		var _res = array_create(0, null_edificio), _lista = edificios_jugador_index[JUGADOR_IA, id_planta_quimica]
		var i = 0
		for(i = array_length(_lista) - 1; i >= 0; i--)
			if _lista[i].select = _modo
				array_push(_res, _lista[i])
		return _res
	}
}
