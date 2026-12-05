function card_begin(_x, _y){
	if card_array[card_count] != 0 or card_array[card_count + 1] != 0
		draw_roundrect(_x, _y, card_array[card_count], card_array[card_count + 1], false)
}