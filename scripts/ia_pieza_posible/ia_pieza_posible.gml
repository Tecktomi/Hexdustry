function ia_pieza_posible(q){
	with control
		return check_colision(q[2], q[3], q[0], q[1]) and (not edificio_bool[# q[2], q[3]] or (edificio_id[# q[2], q[3]].jugador = JUGADOR_IA and (q[0] != id_cruce or array_length(edificio_id[# q[2], q[3]].inputs) < 2)))
}
