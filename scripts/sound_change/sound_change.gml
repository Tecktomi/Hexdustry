function sound_change(){
	var a = 0
	sonido = not sonido
	if not sonido{
		for(a = 0; a < SONIDOS_MAX; a++)
			audio_pause_sound(sonido_id[a])
	}
	else for(a = 0; a < SONIDOS_MAX; a++)
		audio_resume_sound(sonido_id[a])
	audio_stop_sound(snd_rain)
	audio_stop_sound(snd_wind)
	if sonido and clima
		audio_play_sound(bioma = bioma_pradera ? snd_rain : snd_wind, 0, true)
	save_setting("", "sonido", sonido)
}