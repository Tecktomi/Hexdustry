function texto_preparar(texto, ancho = 0){
	with control{
		var halign = draw_get_halign(), valign = draw_get_valign(), clave = $"{ancho}|{draw_get_font()}|{halign}|{valign}|{texto}", m = texto_cache[? clave]
		var temp_cache = 0
		if not is_undefined(m)
			return m
		m = texto_cache_previa[? clave]
		if is_undefined(m)
			m = texto_maquetar(texto_parsear(texto), ancho, halign, valign)
		if ds_map_size(texto_cache) >= TEXTO_CACHE_MAX{
			temp_cache = texto_cache_previa
			texto_cache_previa = texto_cache
			texto_cache = temp_cache
			ds_map_clear(texto_cache)
		}
		texto_cache[? clave] = m
		return m
	}
}
