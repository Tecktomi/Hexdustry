function ia_olvidar_fallos(a, b){
	var i = 0
	with control
		for(i = array_length(ia_fallos_horno) - 3; i >= 0; i -= 3)
			if ia_distancia_celdas(a, b, ia_fallos_horno[i + 1], ia_fallos_horno[i + 2]) <= IA_OLVIDO_RADIO{
				swap_pop(ia_fallos_horno, i + 2)
				swap_pop(ia_fallos_horno, i + 1)
				swap_pop(ia_fallos_horno, i)
			}
}
