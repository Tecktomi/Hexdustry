function ia_fallar_receta(_receta, _recuerdos){
	with control{
		if _receta.liquido >= 0 and array_length(ia_fallos_horno) > _recuerdos
			ia_reintentar(true)
		else
			ia_cancelar_proyecto()
	}
}
