function texto_puntaje(){
	with control{
		var a = 0, b = 0, _rivales = puntaje_rivales(), _texto = "", len = array_length(_rivales)
		var _nombres = [L.puntaje_economia, L.enciclopedia_tecnologia, L.puntaje_territorio, L.win_militar, L.puntaje_total]
		if len > 0{
			_texto = L.puntaje_tu
			for(b = 0; b < len; b++)
				_texto += $" - {_rivales[b] = JUGADOR_IA ? L.jugador_ia : texto_escapar(server_jugadores_nombre[_rivales[b] - 2])}"
			_texto += "\n"
		}
		for(a = 0; a < PUNTAJE_MAX; a++){
			_texto += $"{_nombres[a]}: {floor(puntaje[jugador, a])}"
			for(b = 0; b < len; b++)
				_texto += $" - {floor(puntaje[_rivales[b], a])}"
			_texto += "\n"
		}
		return _texto
	}
}
