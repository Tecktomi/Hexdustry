function scr_horno_electrico(edificio = control.null_edificio){
	with control{
		var index = edificio.index
		var red = edificio.red, red_power = red.eficiencia
		if horno_receta_disponible(edificio.carga){
			//Encender
			if not edificio.start{
				edificio_encender(edificio,,, false)
				edificio.start = true
				edificio.fuel = 1
			}
			edificio.proceso += red_power
			//Producir
			if edificio.proceso >= edificio_proceso[index]{
				horno_producir(edificio)
				edificio.start = false
				edificio_encender(edificio, false,, false)
				edificio.waiting = not mover(edificio)
				edificio.fuel = 0
			}
		}
		if edificio.carga_total > 0
			edificio.waiting = not mover(edificio)
	}
}
