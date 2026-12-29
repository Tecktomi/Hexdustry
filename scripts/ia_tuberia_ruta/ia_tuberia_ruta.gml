function ia_tuberia_ruta(_padre, p){
	with control{
		var _ruta = array_create(0, 0), q = 0, _salto = false, n = xsize * ysize, c = 0
		while p >= 0{
			q = _padre[p div n][# (p mod n) mod xsize, (p mod n) div xsize]
			c = p mod n
			array_insert(_ruta, 0, c mod xsize, c div xsize, _salto or p >= n)
			_salto = p >= n
			p = q
		}
		return _ruta
	}
}
