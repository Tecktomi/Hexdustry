function ia_pegado(e){
	with control{
		var i = 0, _frente = null_edificio
		if e.index != id_enrutador
			return false
		_frente = edificio_tras_cruces(e.a, e.b, e.dir, JUGADOR_IA)
		if _frente = null_edificio or not array_contains(e.outputs, _frente)
			return false
		for(i = array_length(e.outputs) - 1; i >= 0; i--)
			if e.outputs[i] != _frente and not ia_es_industria[e.outputs[i].index]
				return false
		return true
	}
}
