function scr_fabrica_de_lubricante(edificio = control.null_edificio){
	with control
		scr_convertir_liquido(edificio, idl_petroleo, idl_lubricante)
}
