function aplicar_dificultad(){
	with control{
		if dificultad = 0{
			tecnologia = false
			oleadas_tiempo_primera = 240
			oleadas_tiempo = 90
			multiplicador_vida_enemigos = 50
			cheat = false
			if game_mode = GAMEMODE_OLEADAS{
				misiones = array_create(1, def_mision())
				misiones[0].objetivo = idm_sobrevivir_oleadas
				misiones[0].target_num = 15
			}
		}
		else if dificultad = 1{
			tecnologia = true
			tecnologia_precio_multiplicador = 1
			oleadas_tiempo_primera = 180
			oleadas_tiempo = 75
			multiplicador_vida_enemigos = 100
			cheat = false
			if game_mode = GAMEMODE_OLEADAS{
				misiones = array_create(1, def_mision())
				misiones[0].objetivo = idm_sobrevivir_oleadas
				misiones[0].target_num = 22
			}
		}
		else if dificultad = 2{
			tecnologia = true
			tecnologia_precio_multiplicador = 1.5
			oleadas_tiempo_primera = 150
			oleadas_tiempo = 60
			multiplicador_vida_enemigos = 160
			cheat = false
			if game_mode = GAMEMODE_OLEADAS{
				misiones = array_create(1, def_mision())
				misiones[0].objetivo = idm_sobrevivir_oleadas
				misiones[0].target_num = 35
			}
		}
		modo_misiones = (game_mode = GAMEMODE_MISIONES)
		if game_mode = GAMEMODE_INFINITO
			misiones = array_create(0, null_mision)
		else if game_mode = GAMEMODE_MISIONES{
			modo_misiones = true
			misiones = array_create(0, null_mision)
			add_mision()
			mision_actual = -1
		}
		else if game_mode = GAMEMODE_IA{
			misiones = array_create(1, def_mision())
			misiones[0].objetivo = idm_destruir_edificio
			misiones[0].target_id = id_nucleo
			misiones[0].target_num = 1
		}
	}
}