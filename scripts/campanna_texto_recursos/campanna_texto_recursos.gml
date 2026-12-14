function campanna_texto_recursos(_id, _num, _signo = "", _marcar = false, _factor = 1){
	with control{
		var a, _texto = ""
		for(a = 0; a < array_length(_num); a++)
			_texto += (a > 0 ? "," : "") + $" {_signo}{_factor * _num[a]} {recurso_nombre[_id[a]]}" + ((_marcar and campanna_recursos[_id[a]] < _factor * _num[a]) ? " !!" : "")
		return _texto
	}
}
