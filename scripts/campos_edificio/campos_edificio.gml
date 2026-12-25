function campos_edificio(_edificio, _agregado){
	with control{
		if menu != MENU_JUEGO and menu != MENU_EDITOR_JUEGO
			exit
		var _i, _k, _campo, _celdas = _edificio.coordenadas, _nucleo = (_edificio.index = id_nucleo), _solido = tag_edificio_solido[_edificio.index]
		if _solido and is_struct(campo_previo) and campo_previo.paso < array_length(campo_previo.cubos)
			campo_descartar()
		for(_i = is_struct(campo_previo) ? -1 : 0; _i < array_length(campos); _i++){
			_campo = _i < 0 ? campo_previo.campo : campos[_i]
			if _nucleo and _campo.a < 0 and aliados[# _campo.equipo, _edificio.jugador]{
				if _agregado
					campo_agregar_fuente(_campo, _edificio)
				else
					campo_quitar_fuente(_campo, _edificio)
			}
			else if _solido{
				if _agregado
					campo_subir(_campo, _celdas)
				else
					for(_k = 0; _k < array_length(_celdas); _k += 2)
						campo_bajar(_campo, _celdas[_k], _celdas[_k + 1])
			}
		}
	}
}