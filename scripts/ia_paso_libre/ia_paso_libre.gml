function ia_paso_libre(a, b, _junto, _tiles_usados){
	with control{
		if a < 0 or b < 0 or a >= xsize or b >= ysize or ore[# a, b] >= 0 or _tiles_usados[# a, b]
			return false
		var v = ia_bloqueo[# a, b]
		return v < IA_SUELO_JUNTO or (v >= _junto and v < _junto + IA_SUELO_JUNTO)
	}
}
