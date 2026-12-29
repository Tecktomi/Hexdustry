function toca_lado(edificio, _desde, _hasta, _otro, dir = -1){
	with control{
		var i = 0, c = 0, a = 0, b = 0
		for(i = _desde; i <= _hasta; i++){
			c = (edificio.dir + i) mod 6
			if dir >= 0{
				if c = dir
					return true
				continue
			}
			a = edificio.a + DESFACE_A[edificio.b & 1, c]
			b = edificio.b + DESFACE_B[edificio.b & 1, c]
			if a >= 0 and b >= 0 and a < xsize and b < ysize and edificio_bool[# a, b] and edificio_id[# a, b] = _otro
				return true
		}
		return false
	}
}
