function entradas_simulacion(){
	with control{
		if REPRODUCIENDO or chat_input
			exit
		if oleadas and not online and keyboard_check_pressed(vk_enter)
			accion_local(accion_oleada)
		if mision_actual >= 0 and win = 0{
			if mision.objetivo = idm_apretar_ADWS and (keyboard_check(CONTROL_RIGHT) or keyboard_check(CONTROL_LEFT) or keyboard_check(CONTROL_UP) or keyboard_check(CONTROL_DOWN) or (not DEVISE and android_hovering and toque_movido and mouse_check_button(mb_left)))
				mision_evento_local(net_mision_movimiento)
			if in(mision.objetivo, idm_sin_objetivo, idm_cargar_edificio) and not oleadas and keyboard_check_pressed(vk_enter){
				keyboard_clear(vk_enter)
				mision_evento_local(net_mision_continuar)
			}
		}
	}
}