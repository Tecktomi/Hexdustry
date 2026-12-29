function herir_dron(dmg, dron = control.null_dron){
	with control{
		jugador_conteo[# dron.jugador, CONTEO_DMG] += min(dron.vida, dmg)
		dron.vida -= dmg
		if dron.vida <= 0{
			delete_dron(dron)
			return true
		}
		return false
	}
}