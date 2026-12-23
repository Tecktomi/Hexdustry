function ia_distancia_celdas(a, b, aa, bb){
	with control
		return point_distance(pre_abtox[# a + 1, b + 1], pre_abtoy[# a + 1, b + 1], pre_abtox[# aa + 1, bb + 1], pre_abtoy[# aa + 1, bb + 1]) / 28
}
