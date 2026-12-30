function texto_item(tipo, a, acciones, fondo = true, prefijo = ""){
	with control{
		var _sprite = spr_bomba, _nombre = ""
		array_push(acciones, enciclopedia_link, {a : tipo, b : a})
		if tipo = 3{
			_sprite = recurso_sprite[a]
			_nombre = recurso_nombre[a]
		}
		else if tipo = 4{
			_sprite = edificio_sprite[a]
			_nombre = edificio_nombre[a]
		}
		else{
			_sprite = dron_sprite[a]
			_nombre = dron_nombre[a]
		}
		return (fondo ? "/boton" : "/enlace") + texto_sprite(_sprite) + " " + prefijo + _nombre + "/fin_boton"
	}
}
