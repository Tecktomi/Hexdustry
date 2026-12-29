function text_wrap(str, max_width){
	var temp_text = "", parrafos = string_split(str, "\n", true), a = 0, trozos = array_create(0, ""), line_width = 0, b = 0
	var len = array_length(parrafos)
	var len_2 = 0
	for(a = 0; a < len; a++){
	    trozos = string_split(parrafos[a], " ", true)
		line_width = 0
		len_2 = array_length(trozos)
		for(b = 0; b < len_2; b++){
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