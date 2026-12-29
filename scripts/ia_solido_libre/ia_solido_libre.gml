function ia_solido_libre(a, b, dir, _size, _tiles_usados, _mascara = IA_SUELO_TODO){
	with control{
		var v = (_size = 2.5) ? SIZE_2_5[b & 1, dir] : GET_SIZE[b & 1, dir & 1][_size - 1], i = 0, aa = 0, bb = 0
		for(i = array_length(v) - 2; i >= 0; i -= 2){
			aa = a + v[i]
			bb = b + v[i + 1]
			if aa < 0 or bb < 0 or aa >= xsize or bb >= ysize or (ia_bloqueo[# aa, bb] & _mascara) != 0 or _tiles_usados[# aa, bb]
				return false
		}
		return true
	}
}
