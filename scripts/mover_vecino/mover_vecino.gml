function mover_vecino(edificio, out, dir){
	with control{
		var a = edificio.a + DESFACE_A[edificio.b & 1, dir], b = edificio.b + DESFACE_B[edificio.b & 1, dir], temp_edificio
		if edificio_bool[# a, b]{
			temp_edificio = edificio_id[# a, b]
			if mover_check(out, edificio, temp_edificio)
				return temp_edificio
		}
		return null_edificio
	}
}
