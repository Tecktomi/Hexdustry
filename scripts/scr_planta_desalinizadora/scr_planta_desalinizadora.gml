function scr_planta_desalinizadora(edificio = control.null_edificio){
	with control
		scr_convertir_liquido(edificio, idl_agua_salada, idl_agua, idr_sal)
}
