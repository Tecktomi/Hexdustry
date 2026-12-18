function campos_iniciar(){
	with control{
		campos_limpiar()
		campo_de_equipo(JUGADOR_IA, false)
		campo_de_equipo(JUGADOR_IA, true)
	}
}