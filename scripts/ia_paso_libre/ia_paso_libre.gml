function ia_paso_libre(a, b, _rss, _tiles_usados){
	with control{
		if a < 0 or b < 0 or a >= xsize or b >= ysize or ore[# a, b] >= 0 or _tiles_usados[# a, b] or ia_bloqueo[# a, b] >= IA_SUELO_AISLADO
			return false
		return not ia_contacto_ajeno(a, b, _rss, _tiles_usados)
	}
}
