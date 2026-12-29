function medir_eficiencias(){
	with control{
		var i = 0
		var _red = null_red, _flujo = null_flujo
		for(i = array_length(redes) - 1; i >= 0; i--){
			_red = redes[i]
			_red.eficiencia = clamp((red_produccion(_red) + _red.bateria) / max(1, _red.consumo), 0, 1)
		}
		for(i = array_length(flujos) - 1; i >= 0; i--){
			_flujo = flujos[i]
			_flujo.eficiencia = (_flujo.almacen = 0) ? clamp(_flujo.generacion / max(1, _flujo.consumo), 0, 1) : 1
		}
	}
}
