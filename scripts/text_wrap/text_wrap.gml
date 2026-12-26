function text_wrap(str, max_width){
	var temp_text = "", parrafos = string_split(str, "\n", true), a, trozos, line_width, b
	var len_parrafos = array_length(parrafos)
	for(a = 0; a < len_parrafos; a++){
	    trozos = string_split(parrafos[a], " ", true)
		line_width = 0
		var len_trozos = array_length(trozos)
		for(b = 0; b < len_trozos; b++){
			if line_width > max_width{
				temp_text += "\n"
				line_width = 0
			}
			temp_text += trozos[b] + " "
			line_width += string_width(trozos[b] + " ")
		}
		temp_text += "\n"
	}
	return string_trim(temp_text)
}