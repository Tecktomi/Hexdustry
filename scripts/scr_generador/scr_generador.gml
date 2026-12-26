function scr_generador(edificio = control.null_edificio){
	with control{
		var index = edificio.index
		var carga = edificio.carga
		if edificio.fuel > 0{
			edificio.fuel--
			sound_play_edificio(2, edificio.center_x, edificio.center_y)
		}
		if edificio.fuel <= 0{
			//Encender
			if not edificio.eliminar and (carga[idr_carbon] > 0 or carga[idr_compuesto_incendiario] > 0){
				if carga[idr_compuesto_incendiario] > 0{
					edificio.fuel = recurso_combustion[idr_compuesto_incendiario]
					carga[idr_compuesto_incendiario]--
					change_energia(floor(edificio_energia_consumo[index] * 1.2), edificio)
				}
				else if carga[idr_carbon] > 0{
					edificio.fuel = recurso_combustion[idr_carbon]
					carga[idr_carbon]--
					change_energia(edificio_energia_consumo[index], edificio)
				}
				edificio_encender(edificio,, false, false)
				edificio.carga_total--
				mover_in(edificio)
			}
			//Apagar
			else
				edificio_encender(edificio, false,, false)
		}
	}
}