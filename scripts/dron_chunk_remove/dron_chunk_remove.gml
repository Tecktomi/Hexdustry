function dron_chunk_remove(dron = control.null_dron){
	with control{
		array_disorder_remove(chunk_dron[# dron.chunk_x, dron.chunk_y], dron, ptrd_chunk)
		array_disorder_remove(chunk_dron_jugador[dron.jugador][# dron.chunk_x, dron.chunk_y], dron, ptrd_chunk_jugador)
	}
}
