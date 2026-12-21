function texto_limpiar_cache(){
	with control{
		ds_map_clear(texto_cache)
		ds_map_clear(texto_cache_previa)
	}
}
