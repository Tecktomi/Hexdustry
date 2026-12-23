function ia_tuberia_libre(a, b, _tiles_usados){
	with control
		return a >= 0 and b >= 0 and a < xsize and b < ysize and not _tiles_usados[# a, b] and (ia_bloqueo[# a, b] & (IA_SUELO_PARED | IA_SUELO_OCUPADO)) = 0
}
