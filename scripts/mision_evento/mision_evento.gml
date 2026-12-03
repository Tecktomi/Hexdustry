function mision_evento(msg, equipo){
	with control{
		if mision_actual < 0
			exit
		if msg = net_mision_movimiento{
			if mision.objetivo = idm_apretar_ADWS
				mision_counter[equipo]++
		}
		else if msg = net_mision_continuar
			mision_continuar = equipo
	}
}