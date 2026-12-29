function receta_recursos(receta, recursos = RECURSOS_NORMAL){
	with control{
		var a = 0, instruccion = array_create(0, 0), nivel = 0, _receta = array_create(0, array_create(0, 0))
		var len = array_length(receta)
		for(a = 0; a < len; a++){
			instruccion = receta[a]
			nivel = 2
			if instruccion[0] = EDITOR_INSTRUCCION_MENAS
				nivel = (recursos >> (2 * instruccion[1])) & 3
			else if instruccion[0] = EDITOR_INSTRUCCION_MANCHAS or instruccion[0] = EDITOR_INSTRUCCION_PERLIN{
				if instruccion[1] = idt_bauxita
					nivel = (recursos >> RECURSOS_BAUXITA) & 3
				else if instruccion[1] = idt_petroleo
					nivel = (recursos >> RECURSOS_PETROLEO) & 3
				else if instruccion[1] = idt_salar
					nivel = 2 * ((recursos >> RECURSOS_SAL) & 1)
				else if instruccion[1] = idt_lava
					nivel = 2 * ((recursos >> RECURSOS_LAVA) & 1)
				else if instruccion[1] = idt_agua
					nivel = 2 * ((recursos >> RECURSOS_AGUA) & 1)
			}
			if nivel = 2
				array_push(_receta, instruccion)
			else if nivel > 0{
				instruccion = array_concat(array_create(0, 0), instruccion)
				if instruccion[0] = EDITOR_INSTRUCCION_PERLIN
					instruccion[3] = floor(instruccion[3] * ((nivel = 1) ? 0.8 : 1.2))
				else
					instruccion[3] *= (nivel = 1) ? 0.5 : 2
				array_push(_receta, instruccion)
			}
		}
		return _receta
	}
}
