function line_of_sight(x1, y1, x2, y2, _salida){
	with control{
		var _x = x1, _y = y1, _fx = floor(_x / 48), _fy = floor(_y / 28), a, b, _na, _nb, n = 1, i, _pasos, _sx, _sy, _total = point_distance(x1, y1, x2, y2)
		a = array_xytoa[_x - 48 * _fx, _y - 28 * _fy] + _fx
		b = array_xytob[_x - 48 * _fx, _y - 28 * _fy] + 2 * _fy
		_salida[0] = a
		_salida[1] = b
		if _total <= 0
			return n
		_pasos = ceil(_total / 13)
		_sx = (x2 - x1) / _pasos
		_sy = (y2 - y1) / _pasos
		for(i = 1; i <= _pasos; i++){
			_x += _sx
			_y += _sy
			_fx = floor(_x / 48)
			_fy = floor(_y / 28)
			_na = array_xytoa[_x - 48 * _fx, _y - 28 * _fy] + _fx
			_nb = array_xytob[_x - 48 * _fx, _y - 28 * _fy] + 2 * _fy
			if _na != a or _nb != b{
				_salida[2 * n] = _na
				_salida[2 * n + 1] = _nb
				n++
				a = _na
				b = _nb
			}
		}
		return n
	}
}