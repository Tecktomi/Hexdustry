function horno_producir(edificio = control.null_edificio){
	with control{
		var carga = edificio.carga, proceso = edificio_proceso[edificio.index]
		if carga[idr_arena] > 1{
			carga[idr_arena] -= 2
			carga[idr_vidrio]++
			jugador_producido[# edificio.jugador, idr_vidrio]++
			edificio.carga_total--
			edificio.proceso -= proceso
			if carga[idr_sal] > 0{
				carga[idr_sal] -= 0.1
				edificio.carga_total -= 0.1
				edificio.proceso += floor(proceso / 4)
			}
		}
		else if carga[idr_hierro] > 1{
			carga[idr_hierro] -= 2
			carga[idr_acero]++
			jugador_producido[# edificio.jugador, idr_acero]++
			edificio.carga_total--
			edificio.proceso -= 1.5 * proceso
		}
		else if carga[idr_cobre] > 1{
			carga[idr_cobre] -= 2
			carga[idr_bronce]++
			jugador_producido[# edificio.jugador, idr_bronce]++
			edificio.carga_total--
			edificio.proceso -= proceso
		}
		else if carga[idr_alumina] > 1{
			carga[idr_alumina] -= 2
			carga[idr_aluminio]++
			jugador_producido[# edificio.jugador, idr_aluminio]++
			edificio.carga_total--
			edificio.proceso -= proceso
		}
	}
}
