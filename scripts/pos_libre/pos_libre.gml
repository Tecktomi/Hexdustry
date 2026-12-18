function pos_libre(_x, _y, _terrenos_validos){
	with control{
		var _fx = floor(_x / 48), _fy = floor(_y / 28)
		return celda_libre(array_xytoa[_x - 48 * _fx, _y - 28 * _fy] + _fx, array_xytob[_x - 48 * _fx, _y - 28 * _fy] + 2 * _fy, _terrenos_validos)
	}
}