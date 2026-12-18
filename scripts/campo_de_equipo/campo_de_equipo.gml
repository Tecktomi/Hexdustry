function campo_de_equipo(_equipo, _agua){
	with control{
		var _lista = _agua ? campo_equipo_agua : campo_equipo
		if not is_struct(_lista[_equipo])
			_lista[_equipo] = campo_crear(_equipo, _agua, -1, -1)
		return _lista[_equipo]
	}
}