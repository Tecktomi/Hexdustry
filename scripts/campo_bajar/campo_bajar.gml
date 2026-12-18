function campo_bajar(_campo, _a, _b){
	with control{
		if _campo.dis[# _a, _b] = 0
			exit
		campo_stamp++
		campo_marca[# _a, _b] = campo_stamp
		campo_rellenar(_campo, [_a, _b])
	}
}