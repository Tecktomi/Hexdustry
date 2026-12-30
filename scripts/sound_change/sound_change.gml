function sound_change(){
	var a = 0
	sonido = not sonido
	if not sonido{
		for(a = 0; a < SONIDOS_MAX; a++)
			audio_pause_sound(sonido_id[a])
		audio_stop_sound(snd_rain)
		audio_stop_sound(snd_wind)
		clima_volumen = 0
	}
	save_setting("", "sonido", sonido)
}