function ia_saltar_cruces(a, b, dir){
	with control{
		var aa = 0
		do{
			aa = a + DESFACE_A[b & 1, dir]
			b += DESFACE_B[b & 1, dir]
			a = aa
		} until a < 0 or b < 0 or a >= xsize or b >= ysize or not edificio_bool[# a, b] or edificio_id[# a, b].index != id_cruce or edificio_id[# a, b].jugador != JUGADOR_IA
		return [a, b]
	}
}
