function sound_play(sound, x, y, volume = 1, _continuo = false, _tono = 0){
	with control{
		var dis = 0
		if not sonido
			return undefined
		dis = point_distance(x * zoom - camx, y * zoom - camy, room_width / 2, room_height / 2)
		if dis >= (_continuo ? SONIDO_RANGE_CONTINUO : SONIDO_RANGE)
			return undefined
		volume = clamp(zoom * 100 / (100 + dis), 0, volume)
		if not _continuo
			return audio_play_sound(sound, 0, false, volume, 0, _tono > 0 ? _tono * sim_random_range(TONO_MIN, TONO_MAX) : 1)
		volumen[sound] = max(volumen[sound], volume)
	}
}
