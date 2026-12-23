function texto_flujo(edificio, flujo){
	with control{
		var _texto
		if flujo.liquido = -1
			return $"{L.flujo_sin_liquido}!\n"
		if edificio_flujo_consumo[edificio.index] > 0
			_texto = $"  {L.almacen_consumiendo} {round(edificio.flujo_consumo)} {texto_liquido(flujo.liquido)}\n"
		else
			_texto = $"  {L.almacen_produciendo} {abs(round(edificio.flujo_consumo))} {texto_liquido(flujo.liquido)}\n"
		_texto += $"  {flujo.promedio > 0 ? L.almacen_produciendo : L.almacen_consumiendo} {round(abs(flujo.promedio))} {texto_liquido(flujo.liquido)}\n"
		if flujo.almacen_max > 0
			_texto += $"  {L.flujo_almacenado}: {round(flujo.almacen)}/{round(flujo.almacen_max)}\n"
		return _texto
	}
}
