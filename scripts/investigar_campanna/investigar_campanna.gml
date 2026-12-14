function investigar_campanna(index){
	with control{
		if not campanna_investigable(index) or not campanna_alcanza(edificio_precio_id[index], tecnologia_campanna_num[index])
			exit
		campanna_sumar(edificio_precio_id[index], tecnologia_campanna_num[index], -1)
		campanna_tecnologia[index] = true
		guardar_campanna()
	}
}
