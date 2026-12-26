function red_produccion(_red = control.null_red){
	return _red.generacion - max(0, _red.generacion - ENERGIA_LIBRE) * _red.cables / (ENERGIA_CABLES + _red.cables)
}
