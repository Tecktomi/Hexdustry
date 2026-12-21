function campanna_texto_recursos(_id, _num, _signo = "", _marcar = false, _factor = 1, _iconos = true){
	with control{
		var a, _texto = "", _item, _falta
		for(a = 0; a < array_length(_num); a++){
			_item = $"{_signo}{_factor * _num[a]} {_iconos ? texto_recurso(_id[a]) : recurso_nombre[_id[a]]}"
			_falta = _marcar and campanna_recursos[_id[a]] < _factor * _num[a]
			_texto += (_iconos ? "\n  " : (a > 0 ? ", " : " ")) + (_falta ? (_iconos ? texto_colorear(_item, "red") : _item + " !!") : _item)
		}
		return _texto
	}
}
