function ia_investigar(index){
	with control{
		var t = 0
		if ia_desbloqueado(index)
			return true
		t = ia_tecnologia_siguiente(index)
		if is_comprable(tecnologia_precio_id[t], ia_tecnologia_precio(t), JUGADOR_IA, false){
			investigar(t,, false, JUGADOR_IA)
			ia_orden_tiempo = timer
		}
		return ia_desbloqueado(index)
	}
}
