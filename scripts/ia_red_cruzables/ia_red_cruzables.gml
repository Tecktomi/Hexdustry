function ia_red_cruzables(){
	with control{
		if ia_version_cruzables = ia_red_version
			exit
		ia_version_cruzables = ia_red_version
		ia_marcar_cruzables()
	}
}
