function ia_red_emisores(){
	with control{
		if ia_version_emisores = ia_red_version
			exit
		ia_version_emisores = ia_red_version
		ia_marcar_emisores()
	}
}
