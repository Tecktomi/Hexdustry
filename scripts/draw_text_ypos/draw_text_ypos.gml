function draw_text_ypos(x, y, text){
	with control{
		draw_text_xpos(x, y, text)
		return y + text_y
	}
}
