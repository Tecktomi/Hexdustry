function scr_planta_quimica(edificio = control.null_edificio){
	with control{
		var index = edificio.index
		var red = edificio.red, red_power = red.eficiencia
		var flujo = edificio.flujo, flujo_power = flujo.eficiencia
		var carga = edificio.carga
		//Está entregando fluído
		if edificio.fuel > 0{
			edificio.fuel--
			if edificio.fuel <= 0
				edificio_encender(edificio, false)
		}
		if edificio.eliminar{
			change_energia(0, edificio)
			edificio.start = false
			exit
		}
		if (edificio.select = 0 and carga[idr_azufre] >= 2 and (flujo.liquido = -1 or flujo.liquido = idl_acido) and flujo.almacen < flujo.almacen_max) or
			(edificio.select = 1 and flujo.liquido = idl_acido and carga[idr_compuesto_incendiario] >= 1 and carga[idr_explosivo] < 10) or
			(edificio.select = 2 and flujo.liquido = idl_acido and carga[idr_cobre] >= 2 and carga[idr_bateria] < 10){
			//Apagar
			if edificio.energia_consumo_max > 0 and red_power = 0{
				edificio_encender(edificio, false)
				continue
			}
			//Encender
			if not edificio.start{
				edificio_encender(edificio,, (edificio.energia_consumo_max > 0), (edificio.flujo_consumo_max > 0))
				edificio.start = true
				if carga[idr_sal] > 0{
					carga[idr_sal] -= 0.1
					edificio.carga_total -= 0.1
					edificio.proceso += floor(edificio_proceso[index] / 4)
				}
			}
			if edificio.flujo_consumo_max > 0 and edificio.energia_consumo_max > 0
				edificio.proceso += min(flujo_power, red_power) * (1 + 0.3 * edificio.modulo)
			else if edificio.flujo_consumo_max > 0
				edificio.proceso += flujo_power * (1 + 0.3 * edificio.modulo)
			else if edificio.energia_consumo_max > 0
				edificio.proceso += red_power * (1 + 0.3 * edificio.modulo)
			//Producir / Apagar
			if edificio.proceso >= edificio_proceso[index]{
				//Ácido
				if edificio.select = 0{
					carga[idr_azufre] -= 2
					edificio.carga_total -= 2
					flujo.liquido = idl_acido
					edificio.fuel = 60
					mover_in(edificio)
				}
				//Explosivo
				else if edificio.select = 1{
					carga[idr_compuesto_incendiario]--
					carga[idr_explosivo]++
					jugador_producido[# edificio.jugador, idr_explosivo]++
				}
				//Baterías
				else if edificio.select = 2{
					carga[idr_cobre] -= 2
					carga[idr_bateria]++
					jugador_producido[# edificio.jugador, idr_bateria]++
					edificio.carga_total--
				}
				edificio_encender(edificio, false)
				if edificio.flujo_consumo_max < 0
					change_flujo(edificio.flujo_consumo_max, edificio)
				edificio.proceso -= edificio_proceso[index]
				edificio.start = false
				edificio.waiting = not mover(edificio)
			}
		}
		else if edificio.fuel = 0
			edificio_encender(edificio, false)
		if edificio.emisor and edificio.carga_total > 0
			edificio.waiting = not mover(edificio)
	}
}