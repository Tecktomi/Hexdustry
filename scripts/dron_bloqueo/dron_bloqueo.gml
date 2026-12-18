function dron_bloqueo(dron, _a, _b){
	with control{
		return edificio_id[# _a + DESFACE_A[_b & 1, dron.move_dir], _b + DESFACE_B[_b & 1, dron.move_dir]]
	}
}