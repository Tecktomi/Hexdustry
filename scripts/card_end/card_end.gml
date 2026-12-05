function card_end(_x, _y){
	with control{
		card_array[card_count++] = _x
		card_array[card_count++] = _y
	}
}