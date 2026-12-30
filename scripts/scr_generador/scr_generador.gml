function scr_generador(edificio = control.null_edificio){
	with control{
		var index = edificio.index, _rss = -1
		if edificio.fuel > 0{
			edificio.fuel--
			sound_play(2, edificio.center_x, edificio.center_y,, true)
		}
		if edificio.fuel <= 0{
			_rss = quemar_combustible(edificio)
			//Encender
			if _rss >= 0{
				change_energia((_rss = idr_compuesto_incendiario) ? floor(edificio_energia_consumo[index] * 1.2) : edificio_energia_consumo[index], edificio)
				edificio_encender(edificio,, false, false)
			}
			//Apagar
			else
				edificio_encender(edificio, false,, false)
		}
	}
}