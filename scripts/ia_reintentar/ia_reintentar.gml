function ia_reintentar(_red = false){
	with control{
		if ia_reintentos >= IA_REINTENTOS{
			ia_cancelar_proyecto()
			exit
		}
		ia_reintentos++
		if ia_dificultad.segunda and ia_segunda = IA_SEGUNDA_LIBRE
			ia_segunda = IA_SEGUNDA_LISTA
		if _red
			ia_red_version++
		ia_plan = undefined
		array_resize(ia_build_queue, 0)
	}
}
