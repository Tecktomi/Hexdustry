function scr_convertir_liquido(edificio, _entrada, _salida, _residuo = -1){
	with control{
		var index = edificio.index, carga = edificio.carga
		var red = edificio.red, red_power = red.eficiencia
		var flujo = edificio.flujo, flujo_power = flujo.eficiencia, flujo_2 = edificio.flujo_2
		var consumo_real = 0, a = 0
		if flujo.liquido = _entrada and flujo_2.liquido = _salida and (_residuo < 0 or carga[_residuo] < 10) and red_power > 0 and flujo_power > 0{
			change_flujo(edificio.flujo_consumo_max * red_power, edificio)
			//Encender
			if not edificio.start{
				edificio_encender(edificio)
				edificio.start = true
			}
			consumo_real = edificio.flujo_consumo * flujo_power
			a = -consumo_real - edificio.flujo_2_consumo
			edificio.flujo_2_consumo = -consumo_real
			flujo_2.generacion -= a
			edificio.proceso += consumo_real / edificio.flujo_consumo_max
			edificio.draw_rot += consumo_real / edificio.flujo_consumo_max
			//Producir / Apagar
			if edificio.proceso >= edificio_proceso[index]{
				if _residuo >= 0{
					carga[_residuo] += 0.1 + 0.05 * edificio.modulo
					jugador_producido[# edificio.jugador, _residuo] += 0.1 + 0.05 * edificio.modulo
					edificio.carga_total += 0.1 + 0.05 * edificio.modulo
				}
				edificio.proceso -= edificio_proceso[index]
				edificio.start = false
				edificio.waiting = not mover(edificio)
				edificio_encender(edificio, false)
			}
		}
		//Apagar
		else{
			edificio_encender(edificio, false)
			flujo_2.generacion += edificio.flujo_2_consumo
			edificio.flujo_2_consumo = 0
			edificio.start = false
		}
		if edificio.carga_total > 0
			edificio.waiting = not mover(edificio)
	}
}
