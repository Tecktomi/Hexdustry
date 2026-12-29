function ia_proponer(_ordenes, _tipo, _dato, _puntos){
	with control{
		var i = 0, r = null_receta
		var len = 0
		#region Personalidad
			if _tipo = ia_queue_producir{
				r = ia_receta(_dato)
				_puntos *= (r.fabrica < 0) ? ia_personalidad.basicos : 1 + ia_personalidad.avance * r.etapa
			}
			else if _tipo = ia_queue_defender
				_puntos *= ia_personalidad.defensa
			else if _tipo = ia_queue_investigar
				_puntos *= ia_personalidad.investigar
		#endregion
		if _puntos < IA_PUNTOS_MIN or timer < ia_orden_espera[_tipo * 100 + _dato] or (array_length(ia_queue) > 0 and ia_queue[0][0] = _tipo and ia_queue[0][1] = _dato)
			exit
		len = array_length(_ordenes)
		for(i = 0; i < len; i++)
			if _ordenes[i][0] = _tipo and _ordenes[i][1] = _dato{
				_ordenes[i][2] = max(_ordenes[i][2], _puntos)
				exit
			}
		array_push(_ordenes, [_tipo, _dato, _puntos])
	}
}
