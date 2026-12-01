function scr_horno(edificio = control.null_edificio){
	with control{
		var index = edificio.index
		var carga = edificio.carga
		if edificio.fuel > 0{
			edificio.fuel--
			sound_play_edificio(2, edificio.center_x, edificio.center_y)
		}
		if horno_receta_disponible(carga) and
			(carga[idr_carbon] > 0 or carga[idr_compuesto_incendiario] > 0 or edificio.fuel > 0){
			if edificio.fuel = 0{
				if (carga[idr_carbon] > 0 or carga[idr_compuesto_incendiario] > 0){
					if carga[idr_compuesto_incendiario] > 0{
						edificio.fuel = recurso_combustion[idr_compuesto_incendiario]
						carga[idr_compuesto_incendiario]--
					}
					else if carga[idr_carbon] > 0{
						edificio.fuel = recurso_combustion[idr_carbon]
						carga[idr_carbon]--
					}
					edificio_encender(edificio,, false, false)
					edificio.carga_total--
					mover_in(edificio)
				}
				else
					edificio_encender(edificio, false, false, false)
			}
			edificio.proceso++
			if edificio.proceso >= edificio_proceso[index]{
				horno_producir(edificio)
				edificio.waiting = not mover(edificio)
			}
		}
		if edificio.carga_total > 0
			edificio.waiting = not mover(edificio)
	}
}
