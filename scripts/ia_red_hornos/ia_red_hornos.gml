function ia_red_hornos(){
	with control{
		if ia_version_hornos = ia_red_version
			exit
		ia_version_hornos = ia_red_version
		ia_marcar_hornos()
	}
}
