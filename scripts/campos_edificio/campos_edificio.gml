function campos_edificio(_edificio, _agregado){
	with control{
		var i = 0, k = 0, len = 0, len_2 = 0, _nucleo = false, _solido = false, _celdas = array_create(0, 0), _campo = null_campo
		if menu != MENU_JUEGO and menu != MENU_EDITOR_JUEGO
			exit
		_celdas = _edificio.coordenadas
		_nucleo = (_edificio.index = id_nucleo)
		_solido = tag_edificio_solido[_edificio.index]
		if _solido and is_struct(campo_previo) and campo_previo.paso < array_length(campo_previo.cubos)
			campo_descartar()
		len = array_length(campos)
		for(i = is_struct(campo_previo) ? -1 : 0; i < len; i++){
			_campo = i < 0 ? campo_previo.campo : campos[i]
			if _nucleo and _campo.a < 0 and aliados[# _campo.equipo, _edificio.jugador]{
				if _agregado
					campo_agregar_fuente(_campo, _edificio)
				else
					campo_quitar_fuente(_campo, _edificio)
			}
			else if _solido{
				if _agregado
					campo_subir(_campo, _celdas)
				else{
					len_2 = array_length(_celdas)
					for(k = 0; k < len_2; k += 2)
						campo_bajar(_campo, _celdas[k], _celdas[k + 1])
				}
			}
		}
	}
}