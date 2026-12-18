function campo_soltar(_campo){
	with control{
		if not is_struct(_campo)
			exit
		if --_campo.usos <= 0
			campo_destruir(_campo)
	}
}