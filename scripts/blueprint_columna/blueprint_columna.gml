function blueprint_columna(_pieza, mx, _flip){
	with control{
		if _flip and (_pieza.b & 1)
			return _pieza.a + mx + (blueprint_mod2 ? -1 : 1)
		return _pieza.a + mx
	}
}
