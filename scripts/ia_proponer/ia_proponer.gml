function ia_proponer(_ordenes, _tipo, _dato, _puntos){
	with control{
		var i
		if _puntos < IA_PUNTOS_MIN or timer < ia_orden_espera[_tipo * 100 + _dato] or (array_length(ia_queue) > 0 and ia_queue[0][0] = _tipo and ia_queue[0][1] = _dato)
			exit
		var len_ordenes = array_length(_ordenes)
		for(i = 0; i < len_ordenes; i++)
			if _ordenes[i][0] = _tipo and _ordenes[i][1] = _dato{
				_ordenes[i][2] = max(_ordenes[i][2], _puntos)
				exit
			}
		array_push(_ordenes, [_tipo, _dato, _puntos])
	}
}
