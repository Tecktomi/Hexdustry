function dron_chunk_push(dron = control.null_dron){
	with control{
		array_disorder_push(chunk_dron[# dron.chunk_x, dron.chunk_y], dron, ptrd_chunk)
		array_disorder_push(chunk_dron_jugador[dron.jugador][# dron.chunk_x, dron.chunk_y], dron, ptrd_chunk_jugador)
	}
}
