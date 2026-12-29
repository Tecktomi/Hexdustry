function texto_subsuelo(_cantidades){
	with control{
		var _texto = "", a = 0
		for(a = 0; a < rss_max; a++)
			if _cantidades[a] > 0
				_texto += $"  {texto_recurso(a)}: {_cantidades[a]}\n"
			else if _cantidades[a] = -1
				_texto += $"  {texto_recurso(a)}\n"
		return (_texto = "") ? "" : $"{L.almacen_recursos_disponibles}:\n{_texto}"
	}
}
