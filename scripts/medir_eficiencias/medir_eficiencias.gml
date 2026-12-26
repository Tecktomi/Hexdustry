function medir_eficiencias(){
	with control{
		var i, r
		for(i = array_length(redes) - 1; i >= 0; i--){
			r = redes[i]
			r.eficiencia = clamp((red_produccion(r) + r.bateria) / max(1, r.consumo), 0, 1)
		}
		for(i = array_length(flujos) - 1; i >= 0; i--){
			r = flujos[i]
			r.eficiencia = (r.almacen = 0) ? clamp(r.generacion / max(1, r.consumo), 0, 1) : 1
		}
	}
}
