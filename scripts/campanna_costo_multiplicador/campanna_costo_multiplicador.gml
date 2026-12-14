function campanna_costo_multiplicador(territorio){
	with control
		return world_enemigo[territorio] ? CAMPANNA_ENEMIGO_COSTO : 1
}
