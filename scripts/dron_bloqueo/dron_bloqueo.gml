function dron_bloqueo(dron, a, b){
	with control{
		return edificio_id[# a + DESFACE_A[b & 1, dron.move_dir], b + DESFACE_B[b & 1, dron.move_dir]]
	}
}