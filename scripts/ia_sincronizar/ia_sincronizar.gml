function ia_sincronizar(){
	with control{
		if ia_fallos_version != ia_red_version
			ia_fallos = []
		ia_fallos_version = ++ia_red_version
		ia_plan = undefined
		ia_reintentos = 0
		ia_espera = 0
		ia_reparar_pos = 0
		ia_sin_energia = undefined
		ia_analizar_mapa()
	}
}
