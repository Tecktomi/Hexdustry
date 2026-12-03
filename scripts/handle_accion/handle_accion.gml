function handle_accion(buffer){
	with control{
		var _timer = real(buffer_read(buffer, buffer_u32))
		var accion = real(buffer_read(buffer, buffer_u8))
		array_push(cambios, {step : _timer, tipo : cambio_accion, data : {accion : accion}})
	}
}