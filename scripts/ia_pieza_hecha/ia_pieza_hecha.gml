function ia_pieza_hecha(q){
	with control{
		if not edificio_bool[# q[2], q[3]]
			return false
		var e = edificio_id[# q[2], q[3]]
		return e.jugador = JUGADOR_IA and (e.index = q[0] or (q[0] = id_cinta_transportadora and in(e.index, id_cruce, id_cinta_rapida)))
	}
}
