function campo_bajar(_campo, a, b){
	with control{
		if _campo.dis[# a, b] = 0
			exit
		campo_stamp++
		campo_marca[# a, b] = campo_stamp
		campo_rellenar(_campo, [a, b])
	}
}