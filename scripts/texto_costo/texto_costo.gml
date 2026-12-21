function texto_costo(a, cantidad, disponible = infinity){
	var texto = $"{texto_recurso(a)}: {cantidad}"
	return disponible < cantidad ? texto_colorear(texto, "red") : texto
}
