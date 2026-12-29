function camino_calcular_in(edificio = control.null_edificio){
	with control{
		var a = 0
		edificio.array_real[4] = 0
		for(a = 0; a < 6; a++)
			if (a mod 3) != (edificio.dir mod 3) and array_contains(edificio.inputs, edificio_tras_cruces(edificio.a, edificio.b, a, edificio.jugador))
				edificio.array_real[4] += (1 << a)
	}
}
