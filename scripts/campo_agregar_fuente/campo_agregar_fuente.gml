function campo_agregar_fuente(_campo, _nucleo){
	with control
		campo_sembrar(_campo, campo_fuentes_nucleo(_campo, _nucleo, array_create(0, 0)))
}
