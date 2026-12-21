function texto_enlace(sprite, nombre, fondo = true){
	return (fondo ? "/boton" : "/enlace") + texto_sprite(sprite) + " " + nombre + "/fin_boton"
}
