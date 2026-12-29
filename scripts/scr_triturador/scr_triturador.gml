function scr_triturador(edificio = control.null_edificio){
	with control{
		var index = edificio.index
		var red = edificio.red, red_power = red.eficiencia
		var flujo = edificio.flujo
		var carga = edificio.carga, _receta = undefined, _cantidad = 0, i = 0
		var next_proceso = 0
		for(i = array_length(triturador_receta) - 1; i >= 0; i--)
			if carga[triturador_receta[i, 0]] >= max(1, _cantidad) and carga[triturador_receta[i, 1]] < 10{
				_receta = triturador_receta[i]
				_cantidad = carga[_receta[0]]
			}
		if _cantidad > 0{
			//Encender
			next_proceso = red_power * (1 + 0.3 * edificio.modulo)
			if flujo.liquido = idl_lubricante{
				change_flujo(edificio_flujo_consumo[index], edificio)
				next_proceso *= 1 + 0.4 * flujo.eficiencia
			}
			if next_proceso > 0 and not edificio.start{
				edificio_encender(edificio,,, false)
				edificio.start = true
			}
			edificio.proceso += next_proceso
			sound_play_edificio(1, edificio.center_x, edificio.center_y)
			//Producir / apagar
			if edificio.proceso >= edificio_proceso[index]{
				edificio.proceso -= edificio_proceso[index]
				edificio.start = false
				carga[_receta[0]]--
				carga[_receta[1]]++
				jugador_producido[# edificio.jugador, _receta[1]]++
				edificio.waiting = not mover(edificio)
				edificio_encender(edificio, false,, false)
			}
		}
		else
			change_flujo(0, edificio)
		if edificio.carga_total > 0
			edificio.waiting = not mover(edificio)
	}
}