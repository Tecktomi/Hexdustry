function scroll_editor_instrucciones(a, param = {xpos : 0, ypos : 0, ore_names : [""], terreno_filtro : [""]}){
	with control{
		var xpos = param.xpos, ypos = param.ypos, ore_names = param.ore_names
		var instruccion = editor_instrucciones[a], tipo = instruccion[0], dat1 = instruccion[1], dat2 = instruccion[2], dat3 = instruccion[3]
		xpos = 140
		if draw_sprite_boton(spr_basura,, xpos, ypos, 20, 20){
			array_delete(editor_instrucciones, a, 1)
			return infinity
		}
		xpos += 20
		if draw_sprite_boton(spr_flecha,, xpos, ypos, 20, 20)
			procesador_move = a

		xpos += 20
		if tipo = EDITOR_INSTRUCCION_CLEAR{
			xpos = draw_text_xpos(xpos, ypos, $"{L.editor_aplanar_con} ")
			instruccion[1] = scroll_list_begin(xpos, ypos, dat1, terreno_nombre,, 10)
			xpos += text_x
		}
		else if tipo = EDITOR_INSTRUCCION_MANCHAS{
			xpos = draw_text_xpos(xpos, ypos, $"{L.editor_add} ")
			instruccion[1] = scroll_list_begin(xpos, ypos, dat1, terreno_nombre,, 10)
			xpos += text_x
			xpos = draw_text_xpos(xpos, ypos, $" {L.editor_size} ")
			instruccion[2] = draw_boton_text(xpos, ypos, dat2)
			xpos += text_x
			xpos = draw_text_xpos(xpos, ypos, ", ")
			instruccion[3] = draw_boton_text(xpos, ypos, dat3)
			xpos += text_x
			xpos = draw_text_xpos(xpos, ypos, $" {L.editor_veces}")
		}
		else if tipo = EDITOR_INSTRUCCION_BORDES{
			xpos = draw_text_xpos(xpos, ypos, $"{L.editor_al_rededor} ")
			instruccion[1] = scroll_list_begin(xpos, ypos, dat1, terreno_nombre,, 10)
			xpos += text_x
			xpos = draw_text_xpos(xpos, ypos, $" {L.editor_reemplazar} {L.editor_con} ")
			instruccion[3] = scroll_list_begin(xpos, ypos, dat3, terreno_nombre,, 10)
			xpos += text_x
		}
		else if tipo = EDITOR_INSTRUCCION_RUIDO{
			xpos = draw_text_xpos(xpos, ypos, $"{L.editor_Reemplazar} {L.editor_con} ")
			instruccion[2] = scroll_list_begin(xpos, ypos, dat2, terreno_nombre,, 10)
			xpos += text_x
			xpos = draw_text_xpos(xpos, ypos, $" {L.editor_el} ")
			instruccion[3] = draw_boton_text(xpos, ypos, dat3)
			xpos += text_x
			xpos = draw_text_xpos(xpos, ypos, $"% {L.editor_del_tiempo}")
		}
		else if tipo = EDITOR_INSTRUCCION_MENAS{
			xpos = draw_text_xpos(xpos, ypos, $"{L.editor_add} ")
			instruccion[1] = scroll_list_begin(xpos, ypos, dat1, ore_names,, 10)
			xpos += text_x
			xpos = draw_text_xpos(xpos, ypos, $" {L.editor_size} ")
			instruccion[2] = draw_boton_text(xpos, ypos, dat2)
			xpos += text_x
			xpos = draw_text_xpos(xpos, ypos, ", ")
			instruccion[3] = draw_boton_text(xpos, ypos, dat3)
			xpos += text_x
			xpos = draw_text_xpos(xpos, ypos, $" {L.editor_veces}")
			if tag_ore_piedras[instruccion[1]]{
				instruccion[5] = draw_toggle(xpos + 10, ypos, instruccion[5])
				xpos = draw_text_xpos(xpos + 15 + sprite_get_width(spr_toggler), ypos, L.editor_piedra_fondo)
			}
		}
		else if tipo = EDITOR_INSTRUCCION_PERLIN{
			xpos = draw_text_xpos(xpos, ypos, $"{L.editor_add_manchas} ")
			instruccion[1] = scroll_list_begin(xpos, ypos, dat1, terreno_nombre,, 10)
			xpos += text_x
			xpos = draw_text_xpos(xpos, ypos, $" {L.editor_size} ")
			instruccion[3] = draw_boton_text(xpos, ypos, dat3, true)
			xpos += text_x
			xpos = draw_text_xpos(xpos, ypos, $" {L.editor_amplitud} ")
			instruccion[2] = draw_boton_text(xpos, ypos, dat2, true)
			xpos += text_x
		}
		else if tipo = EDITOR_INSTRUCCION_SCCR{
			xpos = draw_text_xpos(xpos, ypos, $"{L.editor_del_manchas} ")
			instruccion[1] = scroll_list_begin(xpos, ypos, dat1, terreno_nombre,, 10)
			xpos += text_x
			xpos = draw_text_xpos(xpos, ypos, $" {L.editor_con} ")
			instruccion[2] = scroll_list_begin(xpos, ypos, dat2, terreno_nombre,, 10)
			xpos += text_x
			xpos = draw_text_xpos(xpos, ypos, $" {L.editor_mas_pequenas} ")
			instruccion[3] = draw_boton_text(xpos, ypos, dat3, true)
		}
		else if tipo = EDITOR_INSTRUCCION_CONTORNO{
			xpos = draw_text_xpos(xpos, ypos, $"{L.editor_add_contorno} ")
			instruccion[1] = scroll_list_begin(xpos, ypos, dat1, terreno_nombre,, 10)
			xpos += text_x
			xpos = draw_text_xpos(xpos, ypos, $" {L.editor_size} ")
			instruccion[3] = draw_boton_text(xpos, ypos, dat3, true)
			xpos += text_x
		}
		else if tipo = EDITOR_INSTRUCCION_AUTOMATA{
			xpos = draw_text_xpos(xpos, ypos, $"{L.editor_add} ")
			instruccion[1] = scroll_list_begin(xpos, ypos, dat1, terreno_nombre,, 10)
			xpos += text_x
			xpos = draw_text_xpos(xpos, ypos, $" {L.editor_automata} ")
			instruccion[2] = draw_boton_text(xpos, ypos, dat2, true)
			xpos += text_x
			xpos = draw_text_xpos(xpos, ypos, $" {L.editor_repetir} ")
			instruccion[3] = draw_boton_text(xpos, ypos, dat3, true)
			xpos += text_x
		}
		else if tipo = EDITOR_INSTRUCCION_CLEAR_RSS
			xpos = draw_text_xpos(xpos, ypos, L.editor_borrar_menas)
		else if tipo = EDITOR_INSTRUCCION_RELLENAR{
			xpos = draw_text_xpos(xpos, ypos, $"{L.editor_rellenar} ")
			instruccion[1] = scroll_list_begin(xpos, ypos, dat1, terreno_nombre,, 10)
			xpos += text_x
			xpos = draw_text_xpos(xpos, ypos, $" {L.editor_con} ")
			instruccion[2] = scroll_list_begin(xpos, ypos, dat2, terreno_nombre,, 10)
			xpos += text_x
		}
		else if tipo = EDITOR_INSTRUCCION_NUCLEO{
			xpos = draw_text_xpos(xpos, ypos, $"{L.editor_nucleo} ")
			instruccion[1] = draw_boton_text(xpos, ypos, dat1, true)
			xpos += text_x
			xpos = draw_text_xpos(xpos, ypos, $"{L.editor_nucleo_borde} ")
			instruccion[2] = draw_boton_text(xpos, ypos, dat2, true)
			xpos += text_x
			xpos = draw_text_xpos(xpos, ypos, $"{L.editor_spawn_borde} ")
			instruccion[3] = draw_boton_text(xpos, ypos, dat3, true)
			xpos += text_x
			xpos = draw_text_xpos(xpos, ypos, $" {L.editor_intentos}, ")
			instruccion[5] = draw_boton_text(xpos, ypos, instruccion[5], true)
			xpos += text_x
			xpos = draw_text_xpos(xpos, ypos, $" {L.editor_nucleo_recursos}")
		}
		else if tipo = EDITOR_INSTRUCCION_APERTURA or tipo = EDITOR_INSTRUCCION_CIERRE{
			xpos = draw_text_xpos(xpos, ypos, $"{tipo = EDITOR_INSTRUCCION_APERTURA ? L.editor_apertura : L.editor_cierre} {L.editor_de} ")
			instruccion[1] = scroll_list_begin(xpos, ypos, dat1, terreno_nombre,, 10)
			xpos += text_x
			if tipo = EDITOR_INSTRUCCION_APERTURA{
				xpos = draw_text_xpos(xpos, ypos, $" {L.editor_reemplazar} {L.editor_con} ")
				instruccion[2] = scroll_list_begin(xpos, ypos, dat2, terreno_nombre,, 10)
				xpos += text_x
			}
			xpos = draw_text_xpos(xpos, ypos, ", ")
			instruccion[3] = draw_boton_text(xpos, ypos, dat3, true)
			xpos += text_x
			xpos = draw_text_xpos(xpos, ypos, $" {L.editor_iteraciones}")
		}
		if not in(tipo, EDITOR_INSTRUCCION_SCCR, EDITOR_INSTRUCCION_RELLENAR, EDITOR_INSTRUCCION_NUCLEO, EDITOR_INSTRUCCION_APERTURA){
			xpos = draw_text_xpos(xpos, ypos, $" {L.editor_sobre} ")
			instruccion[4] = scroll_list_begin(xpos, ypos, instruccion[4] + 1, param.terreno_filtro,, 10) - 1
		}
		if procesador_move >= 0 and mouse_y > ypos and mouse_y < ypos + text_y{
			draw_set_alpha(0.3)
			draw_rectangle(140, ypos, xpos + text_x, ypos + text_y, false)
			draw_set_alpha(1)
			if mouse_check_button_released(mb_left) and a != procesador_move{
				array_insert(editor_instrucciones, a, editor_instrucciones[procesador_move])
				array_delete(editor_instrucciones, procesador_move + (procesador_move > a), 1)
				procesador_move = -1
			}
		}
		param.ypos += text_y
	}
	return -1
}