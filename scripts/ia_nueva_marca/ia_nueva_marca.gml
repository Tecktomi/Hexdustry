function ia_nueva_marca(){
	with control{
		ia_visita_marca += IA_ENRUTADORES_MAX + 1
		return ia_visita_marca
	}
}
