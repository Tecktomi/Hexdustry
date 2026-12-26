function nombre_archivo(texto, extension = ""){
	texto = string_trim(string(texto))
	if extension != "" and string_ends_with(texto, extension)
		texto = string_copy(texto, 1, string_length(texto) - string_length(extension))
	var len_caracteres_invalidos = array_length(control.caracteres_invalidos)
	for(var a = 0; a < len_caracteres_invalidos; a++)
		texto = string_replace_all(texto, control.caracteres_invalidos[a], "")
	return string_trim(texto)
}