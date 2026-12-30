function scr_bomba_hidraulica(edificio = control.null_edificio){
	with control{
		var index = edificio.index
		var red = edificio.red, red_power = red.eficiencia
		var flujo = edificio.flujo, _liquido = edificio.liquido
		if edificio.fuel > 0
			edificio.fuel--
		if edificio.mode and edificio.fuel <= 0 and (flujo.liquido = -1 or flujo.liquido = _liquido) and flujo.almacen < flujo.almacen_max and red_power > 0
			quemar_combustible(edificio)
		//Está encendido
		if (flujo.liquido = -1 or flujo.liquido = _liquido) and red_power > 0 and (not edificio.mode or edificio.fuel > 0){
			change_flujo(red_power * edificio_flujo_consumo[index] * edificio.select / 3 * (1 + 0.2 * edificio.modulo), edificio)
			edificio_encender(edificio,,, false, false)
			flujo.generacion -= edificio.proceso
			edificio.draw_rot += red_power
			if flujo.almacen >= flujo.almacen_max and flujo.generacion >= flujo.consumo
				edificio_encender(edificio, false,,, false)
			if flujo.liquido != idl_lava and _liquido = idl_lava
				encender_luz(, edificio)
			flujo.liquido = _liquido
		}
		else
			edificio_encender(edificio, false,,, false)
	}
}