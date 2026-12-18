function line_of_sight(x1, y1, x2, y2, _salida){
	with control{
		var _x = x1, _y = y1, _fx = floor(_x / 48), _fy = floor(_y / 28), _a, _b, _na, _nb, _n = 1, _i, _pasos, _sx, _sy, _total = point_distance(x1, y1, x2, y2)
		_a = array_xytoa[_x - 48 * _fx, _y - 28 * _fy] + _fx
		_b = array_xytob[_x - 48 * _fx, _y - 28 * _fy] + 2 * _fy
		_salida[0] = _a
		_salida[1] = _b
		if _total <= 0
			return _n
		_pasos = ceil(_total / 13)
		_sx = (x2 - x1) / _pasos
		_sy = (y2 - y1) / _pasos
		for(_i = 1; _i <= _pasos; _i++){
			_x += _sx
			_y += _sy
			_fx = floor(_x / 48)
			_fy = floor(_y / 28)
			_na = array_xytoa[_x - 48 * _fx, _y - 28 * _fy] + _fx
			_nb = array_xytob[_x - 48 * _fx, _y - 28 * _fy] + 2 * _fy
			if _na != _a or _nb != _b{
				_salida[2 * _n] = _na
				_salida[2 * _n + 1] = _nb
				_n++
				_a = _na
				_b = _nb
			}
		}
		return _n
	}
}