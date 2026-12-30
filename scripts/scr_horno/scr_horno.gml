function scr_horno(edificio = control.null_edificio){
	with control{
		var index = edificio.index
		var _encendido = false
		if edificio.fuel > 0{
			edificio.fuel--
			sound_play(2, edificio.center_x, edificio.center_y,, true)
		}
		_encendido = edificio.fuel > 0
		if horno_receta_disponible(edificio.carga) and (_encendido or quemar_combustible(edificio) >= 0){
			if not _encendido
				edificio_encender(edificio,, false, false)
			edificio.proceso++
			if edificio.proceso >= edificio_proceso[index]{
				horno_producir(edificio)
				edificio.waiting = not mover(edificio)
			}
		}
		else if edificio.fuel = 0
			encender_luz(false, edificio)
		if edificio.carga_total > 0
			edificio.waiting = not mover(edificio)
	}
}
