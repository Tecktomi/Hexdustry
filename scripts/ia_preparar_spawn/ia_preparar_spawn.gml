function ia_preparar_spawn(){
	with control{
		ia_despejar_spawn()
		var _pos = ia_ubicar_nucleo()
		ia_despeje_a = _pos[0]
		ia_despeje_b = _pos[1]
		despejar_nucleo(ia_despeje_a, ia_despeje_b, true)
		campos_recalcular()
		ia_spawn_preparado = true
		return _pos
	}
}