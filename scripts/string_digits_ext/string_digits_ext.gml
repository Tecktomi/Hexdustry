function string_digits_ext(text){
	var len = string_length(text), output = ""
	var a = 0
	for(a = 1; a <= len; a++)
		if control.DIGITS[string_byte_at(text, a)]
			output += string_char_at(text, a)
	if string_digits(output) = ""
		return ""
	try{
		real(output)
	}
	catch(_error){
		return ""
	}
	return output
}