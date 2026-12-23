function draw_text_ypos(x, y, text, info = false){
	with control{
		draw_text_xpos(x, y, text, info)
		return y + text_y
	}
}
