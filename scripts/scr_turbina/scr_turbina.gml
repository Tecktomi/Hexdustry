function scr_turbina(edificio = control.null_edificio){
	with control{
		var index = edificio.index
		var flujo = edificio.flujo, flujo_power = flujo.eficiencia
		//Ya está encendido
		if edificio.fuel > 0{
			edificio.fuel--
			if flujo.liquido = -1 or flujo.liquido = idl_agua{
				edificio.draw_rot += flujo_power
				change_energia(edificio_energia_consumo[index] * flujo_power, edificio)
				sound_play(2, edificio.center_x, edificio.center_y,, true)
			}
		}
		if edificio.fuel = 0 and flujo.liquido = idl_agua{
			//Encender
			if flujo_power > 0 and quemar_combustible(edificio) >= 0{
				edificio_encender(edificio)
				change_energia(edificio_energia_consumo[index] * flujo_power, edificio)
				change_flujo(edificio_flujo_consumo[index] * (1 - 0.25 * edificio.modulo), edificio)
			}
			//Apagar
			else
				edificio_encender(edificio, false)
		}
	}
}