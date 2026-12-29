function ia_pieza_hecha(q){
	with control{
		var e = null_edificio
		if not edificio_bool[# q[2], q[3]]
			return false
		e = edificio_id[# q[2], q[3]]
		return e.jugador = JUGADOR_IA and (e.index = q[0] or (tag_edificio_cinta[q[0]] and (e.index = id_cruce or (tag_edificio_cinta[e.index] and tag_edificio_cinta_reforzada[e.index] = tag_edificio_cinta_reforzada[q[0]]))))
	}
}
