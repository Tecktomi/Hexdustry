function scr_horno_lava(edificio = control.null_edificio){
	with control{
		var index = edificio.index
		var flujo = edificio.flujo, flujo_power = flujo.eficiencia
		var carga = edificio.carga
		if flujo.liquido = idl_lava and horno_receta_disponible(carga){
			//Encender
			if not edificio.start{
				edificio_encender(edificio,, false)
				edificio.start = true
			}
			edificio.proceso += flujo_power
			//Producir / Apagar
			if edificio.proceso >= edificio_proceso[index]{
				horno_producir(edificio)
				edificio.start = false
				edificio.waiting = not mover(edificio)
				edificio_encender(edificio, false, false)
			}
		}
		if edificio.carga_total > 0
			edificio.waiting = not mover(edificio)
	}
}