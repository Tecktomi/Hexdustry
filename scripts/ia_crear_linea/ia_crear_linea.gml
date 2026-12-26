function ia_crear_linea(_yacimiento, _rss, _cola, _tronco, _limite, _sa, _sb, _fa, _fb){
	return {
		yacimiento : _yacimiento,
		suministro : is_undefined(_yacimiento),
		rss : _rss,
		cola : _cola,
		tronco : _tronco,
		pos : 0,
		hasta : 0,
		limite : _limite,
		pedidos : 0,
		activos : array_create(0, array_create(2, 0)),
		sa : _sa,
		sb : _sb,
		fa : _fa,
		fb : _fb,
		abierta : false,
		espera : 0,
		intentos : 0}
}
