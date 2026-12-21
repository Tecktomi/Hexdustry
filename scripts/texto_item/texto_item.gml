function texto_item(tipo, a, acciones, fondo = true, prefijo = ""){
	with control{
		array_push(acciones, enciclopedia_link, {a : tipo, b : a})
		if tipo = 3
			return texto_enlace(recurso_sprite[a], prefijo + recurso_nombre[a], fondo)
		if tipo = 4
			return texto_enlace(edificio_sprite[a], prefijo + edificio_nombre[a], fondo)
		return texto_enlace(dron_sprite[a], prefijo + dron_nombre[a], fondo)
	}
}
