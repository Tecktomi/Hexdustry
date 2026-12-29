function herir_edificio(dmg, edificio = control.null_edificio, estadistica = true){
	var a = 0, temp_edificio = control.null_edificio
	if edificio.vida = edificio_vida[edificio.index]{
		for(a = array_length(edificio.reparadores_cercanos) - 1; a >= 0; a--){
			temp_edificio = edificio.reparadores_cercanos[a]
			array_push(temp_edificio.edificios_cercanos_heridos, edificio)
		}
	}
	if estadistica
		jugador_conteo[# edificio.jugador, CONTEO_DMG] += min(edificio.vida, dmg)
	if edificio.jugador = JUGADOR_IA and dmg > 0
		control.ia_ultimo_ataque = control.timer
	edificio.vida -= dmg
	if edificio.vida <= 0{
		delete_edificio(edificio, true)
		return true
	}
	return false
}