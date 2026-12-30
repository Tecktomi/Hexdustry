function ia_medir_agua(){
	with control{
		var _agua = array_create(0, 0), _dulce = array_create(0, 0), _salada = array_create(0, 0), _petroleo = array_create(0, 0), _hielo = array_create(0, 0), _baja = false, a = 0, b = 0, t = 0, i = 0
		ds_grid_clear(ia_grid_agua, infinity)
		ds_grid_clear(ia_grid_dulce, infinity)
		ds_grid_clear(ia_grid_salada, infinity)
		ds_grid_clear(ia_grid_petroleo, infinity)
		for(a = 0; a < xsize; a++)
			for(b = 0; b < ysize; b++){
				t = terreno[# a, b]
				if tag_terreno_liquido[t] = idl_agua{
					ia_grid_dulce[# a, b] = 0
					ia_grid_agua[# a, b] = 0
					array_push(_dulce, a, b)
					array_push(_agua, a, b)
				}
				else if tag_agua_baja[t]{
					ia_grid_agua[# a, b] = 0
					array_push(_agua, a, b)
					_baja = true
				}
				if tag_terreno_liquido[t] = idl_agua_salada{
					ia_grid_salada[# a, b] = 0
					array_push(_salada, a, b)
				}
				if t = idt_hielo
					array_push(_hielo, a, b)
				if tag_terreno_liquido[t] = idl_petroleo{
					ia_grid_petroleo[# a, b] = 0
					array_push(_petroleo, a, b)
				}
			}
		#region Sacarla del hielo si no hay otra
			ia_hielo = (array_length(_dulce) = 0 and not _baja and array_length(_hielo) > 0)
			if ia_hielo{
				_dulce = _hielo
				for(i = array_length(_hielo) - 2; i >= 0; i -= 2)
					ia_grid_dulce[# _hielo[i], _hielo[i + 1]] = 0
			}
		#endregion
		ia_distancia_liquido(ia_grid_dulce, _dulce)
		ia_distancia_liquido(ia_grid_salada, _salada)
		if _baja
			ia_distancia_liquido(ia_grid_agua, _agua)
		else
			ds_grid_copy(ia_grid_agua, ia_grid_dulce)
		ia_distancia_liquido(ia_grid_petroleo, _petroleo)
	}
}
