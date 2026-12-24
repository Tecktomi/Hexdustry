function mover_vecino(edificio, out, dir){
	with control{
		var e = edificio_tras_cruces(edificio.a, edificio.b, dir, edificio.jugador)
		return mover_check(out, edificio, e) ? e : null_edificio
	}
}
