function change_energia(energia, edificio = control.null_edificio){
	var index = 0, a = 0, red = control.null_red
	if energia = edificio.energia_consumo
		exit
	index = edificio.index
	if edificio_energia[index]{
		red = edificio.red
		a = energia - edificio.energia_consumo
		edificio.energia_consumo = energia
		//Fábrica
		if edificio.energia_consumo_max >= 0
			red.consumo += a
		//Generador
		else
			red.generacion -= a
	}
}