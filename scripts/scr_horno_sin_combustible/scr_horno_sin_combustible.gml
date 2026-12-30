function scr_horno_sin_combustible(edificio = control.null_edificio){
	with control{
		var _electrico = (edificio.index = id_horno_electrico)
		if (_electrico or edificio.flujo.liquido = idl_lava) and horno_receta_disponible(edificio.carga){
			//Encender
			if not edificio.start{
				edificio_encender(edificio,, _electrico, not _electrico)
				edificio.start = true
			}
			edificio.proceso += _electrico ? edificio.red.eficiencia : edificio.flujo.eficiencia
			//Producir / Apagar
			if edificio.proceso >= edificio_proceso[edificio.index]{
				horno_producir(edificio)
				edificio.start = false
				edificio_encender(edificio, false, _electrico, not _electrico)
				edificio.waiting = not mover(edificio)
			}
		}
		if edificio.carga_total > 0
			edificio.waiting = not mover(edificio)
	}
}
