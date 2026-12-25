function campo_descartar(){
	with control{
		if is_struct(campo_previo){
			ds_grid_destroy(campo_previo.campo.dis)
			ds_grid_destroy(campo_previo.campo.lab)
		}
		campo_previo = undefined
	}
}
