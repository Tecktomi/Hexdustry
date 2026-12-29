function edificio_tras_cruces(a, b, dir, _jugador){
	with control{
		var c = 0, e = null_edificio
		do{
			c = a + DESFACE_A[b & 1, dir]
			b += DESFACE_B[b & 1, dir]
			a = c
			if a < 0 or b < 0 or a >= xsize or b >= ysize or not edificio_bool[# a, b]
				return null_edificio
			e = edificio_id[# a, b]
			if aliados[# _jugador, e.jugador]
				return null_edificio
		}
		until e.index != id_cruce
		return e
	}
}
