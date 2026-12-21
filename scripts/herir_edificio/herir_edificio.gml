function herir_edificio(dmg, edificio = control.null_edificio, estadistica = true){
	if edificio.vida = edificio_vida[edificio.index]{
		var a, temp_edificio
		for(a = array_length(edificio.reparadores_cercanos) - 1; a >= 0; a--){
			temp_edificio = edificio.reparadores_cercanos[a]
			array_push(temp_edificio.edificios_cercanos_heridos, edificio)
		}
	}
	if estadistica{
		if aliados[# edificio.jugador, jugador]
			dmg_causado += min(edificio.vida, dmg)
		else
			dmg_recibido += min(edificio.vida, dmg)
	}
	if edificio.jugador = JUGADOR_IA and dmg > 0
		control.ia_ultimo_ataque = control.timer
	edificio.vida -= dmg
	if edificio.vida <= 0{
		delete_edificio(edificio, true)
		return true
	}
	return false
}