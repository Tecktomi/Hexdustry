function xytob(_x, _y){
	with control{
		return array_xytob[_x - 48 * floor(_x / 48), _y - 28 * floor(_y / 28)] + 2 * floor(_y / 28)
	}
}