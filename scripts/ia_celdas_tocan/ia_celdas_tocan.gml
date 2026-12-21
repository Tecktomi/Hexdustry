function ia_celdas_tocan(_celdas, _otras){
	for(var i = 0; i < array_length(_celdas); i += 2)
		if ia_contactos(_celdas[i], _celdas[i + 1], _otras) > 0
			return true
	return false
}
