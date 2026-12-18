function xytoa(_x, _y){
	with control{
		return array_xytoa[_x - 48 * floor(_x / 48), _y - 28 * floor(_y / 28)] + floor(_x / 48)
	}
}