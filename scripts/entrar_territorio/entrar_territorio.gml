function entrar_territorio(territorio){
	with control{
		var buffer = -1, _cargada = false
		territorio_actual = territorio
		if (territorio = campanna_en_curso or territorio = campanna_defensa or world_visible[territorio] = 2) and file_exists($"Tutorial/territorio{territorio}.save"){
			buffer = buffer_load($"Tutorial/territorio{territorio}.save")
			_cargada = load_game_buffer(buffer)
			buffer_delete(buffer)
			if _cargada and world_visible[territorio] = 2 and territorio != campanna_defensa
				oleadas = false
		}
		if menu != MENU_JUEGO{
			if world_escenario[territorio] != ""{
				if load_escenario_buffer(world_escenario[territorio]) != ""
					game_start()
				if world_enemigo[territorio]
					multiplicador_vida_enemigos *= CAMPANNA_ENEMIGO_VIDA
			}
			else{
				if xsize != world_xsize or ysize != world_ysize{
					xsize = world_xsize
					ysize = world_ysize
					set_grid_size()
				}
				biome_seed = world_bioma[territorio]
				seed = world_semilla[territorio]
				mapa_recursos = world_recursos[territorio]
				while not generar_mapa(seed, receta_recursos(bioma_receta[biome_seed], mapa_recursos)){}
				bioma = biome_seed
				if seed != world_semilla[territorio]{
					world_semilla[territorio] = seed
					ini_open("settings.ini")
					ini_write_real("World semilla", string(territorio), seed)
					ini_close()
				}
				randomize()
				mapa = -1
				game_mode = GAMEMODE_OLEADAS
				dificultad = min(2, (world_nivel_territorio[territorio] - 1) div 2 + world_enemigo[territorio])
				aplicar_dificultad()
				game_start()
			}
		}
		if menu != MENU_JUEGO{
			territorio_actual = -1
			exit
		}
		tutorial = world_tutorial[territorio]
		cheat = false
		campanna_partida = territorio = campanna_defensa ? PARTIDA_CAMPANNA_DEFENSA : (world_enemigo[territorio] ? PARTIDA_CAMPANNA_ENEMIGO : PARTIDA_CAMPANNA_ATAQUE)
		if territorio = campanna_defensa and not (_cargada and campanna_defensa_iniciada){
			misiones = array_create(1, def_mision())
			misiones[0].objetivo = idm_sobrevivir_oleadas
			misiones[0].target_num = campanna_defensa_oleadas[(world_nivel_territorio[territorio] - 1) div 2]
			modo_misiones = false
			mision_actual = -1
			pasar_mision()
			oleadas = true
			campanna_defensa_iniciada = true
			guardar_campanna()
		}
		if campanna_en_curso = -1 and campanna_defensa != territorio and world_visible[territorio] = 1{
			campanna_sumar(world_costo_id[territorio], world_costo_num[territorio], -campanna_costo_multiplicador(territorio))
			campanna_en_curso = territorio
			pasar_turno()
		}
	}
}
