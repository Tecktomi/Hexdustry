var a = 0, b = 0, c = 0, len = 0, phi = 0, giro_cos = 0, giro_sin = 0, giro_x = 0, a1 = 0, a2 = 0, a3 = 0, b1 = 0, b2 = 0, b3 = 0, actual = 0, radio = 0
var nx = 0, ny = 0, nz = 0, largo = 0, comunes = 0, pincel_minx = 0, pincel_maxx = 0, pincel_miny = 0, pincel_maxy = 0, len_2 = 0, pincel_g = -1
var pincel_gi = -1, len_3 = 0, d = 0, e = 0, i = 0, j = 0, k = 0, m = 0, p = 0, q = 0, t = 0, _grupo = 0, index = 0, len_4 = 0, len_5 = 0, u = 0, _rss = 0
var _etapa = 0, _nivel = 0, _tipo = 0, _terrenos = 0, _bombas = 0, _ore = 0, _planta = 0, _comun = 0, _size = 0, edi_count = 0, latitud = 0, longitud = 0
var _insumo = 0, flag = false, _cambio = true, _toca = false, stable = false, angle_dir = array_create(0, 0), _sprites = array_create(0, 0)
var _nombres = array_create(0, ""), _valores = array_create(0, 0), ico = array_create(0, array_create(0, 0)), punto = array_create(0, array_create(0, 0))
var vecinos = array_create(0, 0), cara = array_create(0, 0), v0 = array_create(0, 0), v1 = array_create(0, 0), v2 = array_create(0, 0)
var pincel_src = array_create(0, 0), modulo_edificios = array_create(0, array_create(0, 0)), v = array_create(0, 0), _base = array_create(0, 0)
var _xy = array_create(0, 0), _liquidos = array_create(0, 0), _entra = array_create(0, array_create(0, 0)), _combustible = array_create(0, 0)
var _sale = array_create(0, 0), _pedidos = array_create(0, false), _basicos = array_create(0, false), _lista = array_create(0, 0)
var _huella = array_create(0, 0), _anillo = array_create(0, 0), _celdas = array_create(0, 0), _borde = array_create(0, 0), _entrada = array_create(0, 0)
var _frente = array_create(0, array_create(0, 0)), _lados = array_create(0, {}), _pipa = array_create(0, 0), _usadas = array_create(0, 0)
var cola = array_create(0, 0), pila = array_create(0, 0), _transformacion = array_create(0, 0), _mejoras = array_create(0, array_create(0, 0))
var _pie = array_create(0, 0), n = {}, _lado = {}, _proceso = {}, _receta = {}, _plantilla = {}
randomize()
#region xytoab
	array_xytoa = [[-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1],[-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1],[-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1],[-1,-1,-1,-1,-1,-1,-1,-1,-1,0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1],[-1,-1,-1,-1,-1,-1,-1,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1],[-1,-1,-1,-1,-1,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1],[-1,-1,-1,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1],[-1,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1],[-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]]
	array_xytob = [[-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,0,1,1,1,1,1,1,1,1,1,1,1,1,1],[-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1],[-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1],[-1,-1,-1,-1,-1,-1,-1,-1,-1,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1],[-1,-1,-1,-1,-1,-1,-1,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1,1],[-1,-1,-1,-1,-1,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1],[-1,-1,-1,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1],[-1,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1],[-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[-2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[-2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[-2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[-2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[-2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[-2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[-2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[-2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[-2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[-2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[-2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[-2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[-2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[-2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[-2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],[-1,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1],[-1,-1,-1,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1],[-1,-1,-1,-1,-1,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1],[-1,-1,-1,-1,-1,-1,-1,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,1],[-1,-1,-1,-1,-1,-1,-1,-1,-1,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1],[-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1],[-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1],[-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,0,1,1,1,1,1,1,1,1,1,1,1,1,1],[-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,1,1,1,1,1,1,1,1,1,1,1],[-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,1,1,1,1,1,1,1,1,1,1,1],[-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,1,1,1,1,1,1,1,1,1,1,1],[-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,1,1,1,1,1,1,1,1,1,1,1],[-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,1,1,1,1,1,1,1,1,1,1,1],[-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,1,1,1,1,1,1,1,1,1,1,1],[-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,1,1,1,1,1,1,1,1,1,1,1],[-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,1,1,1,1,1,1,1,1,1,1,1],[-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,1,1,1,1,1,1,1,1,1,1,1],[-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,1,1,1,1,1,1,1,1,1,1,1],[-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,1,1,1,1,1,1,1,1,1,1,1],[-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,1,1,1,1,1,1,1,1,1,1,1],[-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,1,1,1,1,1,1,1,1,1,1,1],[-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,1,1,1,1,1,1,1,1,1,1,1],[-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,1,1,1,1,1,1,1,1,1,1,1]]
#endregion
#region MACROS
	#region VERSION
		#macro ESCENARIO_VERSION 2026_12_26
		#macro FILE_VERSION 2027_01_07
		#macro PROCESADOR_VERSION 2026_10_02
		#macro GRABACION_VERSION 2027_01_17
	#endregion
	#region RANGE
		#macro CABLE_RANGE 90
		#macro TORRE_TENSION_RANGE 1000
		#macro PLANTA_NUCLEAR_RANGE 400
		#macro PLANTA_RECICLAJE_RANGE 250
		#macro PUERTO_CARGA_INSTRUCCIONES 3
		#macro ENEMIGO_CERCA 100
		#macro MORTERO_MIN_RANGE 100
		#macro SONIDO_RANGE 800
		#macro SONIDO_RANGE_CONTINUO 700
	#endregion
	#region REFINERIA
		#macro REFINERIA_PLASTICO 50
		#macro BATERIA_CAPACIDAD 2500
	#endregion
	#region ENERGIA
		#macro ENERGIA_LIBRE 1000
		#macro ENERGIA_CABLES 100
	#endregion
	#region MUNICION
		#macro municion_tipo_normal 0
		#macro municion_tipo_misil 1
		#macro municion_tipo_gas 2
		#macro municion_tipo_mortero 3
		#macro municion_tipo_perforadora 4
		#macro MORTERO_SOMBRA 3
		#macro MORTERO_VELOCIDAD 10
		#macro MORTERO_VELOCIDAD_TITAN 6
		#macro MORTERO_BALA 3
		#macro MARCA_RADIO 20
	#endregion
	#region TONO
		#macro TONO_MIN 0.9
		#macro TONO_MAX 1.1
		#macro TONO_MORTERO 0.5
		#macro TONO_VOLUMEN 0.2
	#endregion
	#region MUERTE DE DRONES
		#macro DRON_SOMBRA 20
		#macro CAIDA_TIEMPO 75
		#macro CAIDA_FRENO 0.5
		#macro CAIDA_CURVA 15
		#macro CAIDA_GIRO 100
		#macro CAIDA_ESCALA 0.5
		#macro CAIDA_HUMO 2
		#macro CAIDA_DMG 2
		#macro CAIDA_RADIO 40
		#macro CAIDA_RADIO_VIDA 0.1
		#macro HUNDIMIENTO_TIEMPO 120
		#macro HUNDIMIENTO_VELOCIDAD 0.5
	#endregion
	#region PATAS DEL TITÁN
		#macro PATA_CANTIDAD 4
		#macro PATA_SIZE 7
		#macro PATA_LARGO 36
		#macro PATA_REPOSO 32
		#macro PATA_HOLGURA 6
		#macro PATA_PASO 10
		#macro PATA_ADELANTO 1.2
		#macro PATA_VELOCIDAD 0.2
		#macro PATA_LEJOS 90
	#endregion
	#region MENUS
		#macro MENU_PRINCIPAL 0
		#macro MENU_JUEGO 1
		#macro MENU_EDITOR 2
		#macro MENU_EDITOR_JUEGO 3
		#macro MENU_CAMPANNA 4
	#endregion
	#region EDITOR_INSTRUCCION
		#macro EDITOR_INSTRUCCION_CLEAR 0
		#macro EDITOR_INSTRUCCION_MANCHAS 1
		#macro EDITOR_INSTRUCCION_BORDES 2
		#macro EDITOR_INSTRUCCION_RUIDO 3
		#macro EDITOR_INSTRUCCION_MENAS 4
		#macro EDITOR_INSTRUCCION_PERLIN 5
		#macro EDITOR_INSTRUCCION_SCCR 6
		#macro EDITOR_INSTRUCCION_CONTORNO 7
		#macro EDITOR_INSTRUCCION_AUTOMATA 8
		#macro EDITOR_INSTRUCCION_CLEAR_RSS 9
		#macro EDITOR_INSTRUCCION_RELLENAR 10
		#macro EDITOR_INSTRUCCION_NUCLEO 11
		#macro EDITOR_INSTRUCCION_APERTURA 12
		#macro EDITOR_INSTRUCCION_CIERRE 13
	#endregion
	#region GENERACION_GPU
		#macro GPU_METODO_HEX 0
		#macro GPU_METODO_BUCLE 1
		#macro GPU_FORZAR_AUTO -1
		#macro GPU_FORZAR_CPU 0
		#macro GPU_FORZAR_GPU 1
		#macro GPU_BITS_ANCHO 256
		#macro GPU_OCTAVA_MAX 6
		#macro GPU_UMBRAL_MAX 1000
		#macro GPU_PRUEBA_XSIZE 41
		#macro GPU_PRUEBA_YSIZE 63
		#macro GPU_PRUEBA_SEMILLA 4242
	#endregion
	#region RECURSOS_TERRENO
		#macro RECURSOS_BAUXITA 8
		#macro RECURSOS_PETROLEO 10
		#macro RECURSOS_SAL 12
		#macro RECURSOS_LAVA 13
		#macro RECURSOS_AGUA 14
		#macro RECURSOS_NORMAL 0x7AAA
	#endregion
	#region TUTORIAL_CAMPANNA
		#macro TUTORIAL_CAMPANNA_NINGUNO 0
		#macro TUTORIAL_CAMPANNA_ABRIR 1
		#macro TUTORIAL_CAMPANNA_HORNO 2
		#macro TUTORIAL_CAMPANNA_RIFLE 3
		#macro TUTORIAL_CAMPANNA_TURNO 4
		#macro TUTORIAL_CAMPANNA_CERRAR 5
		#macro TUTORIAL_CAMPANNA_ATACAR 6
	#endregion
	#region CAMPANNA
		#macro CAMPANNA_CAPITAL_ENEMIGA 6
		#macro CAMPANNA_ENEMIGO_COSTO 2
		#macro CAMPANNA_ENEMIGO_VIDA 1.6
		#macro CAMPANNA_MEJORA_MAX 3
		#macro CAMPANNA_MEJORA_COSTO 3
		#macro CAMPANNA_MENSAJE_NINGUNO 0
		#macro CAMPANNA_MENSAJE_VICTORIA 1
		#macro CAMPANNA_MENSAJE_DERROTA 2
		#macro PARTIDA_CAMPANNA_ATAQUE 0
		#macro PARTIDA_CAMPANNA_DEFENSA 1
		#macro PARTIDA_CAMPANNA_ENEMIGO 2
	#endregion
	#region IDIOMAS
		#macro IDIOMA_INGLES 0
		#macro IDIOMA_ESPANOL 1
		#macro IDIOMA_RUSO 2
	#endregion
	#region GAMEMODE
		#macro GAMEMODE_OLEADAS 0
		#macro GAMEMODE_INFINITO 1
		#macro GAMEMODE_MISIONES 2
		#macro GAMEMODE_IA 3
	#endregion
	#region PAUSA
		#macro pausa_general 0
		#macro pausa_online 1
		#macro pausa_ajuste 2
		#macro pausa_control 3
	#endregion
	#region TIPS
		#macro TIP_ENERGIA 0
		#macro TIP_CINTA 1
		#macro TIP_GENERADOR 2
		#macro TIP_CABLES 3
		#macro TIP_HORNO 4
		#macro TIP_ATASCO 5
		#macro TIP_LIQUIDO 6
		#macro TIP_NUCLEAR 7
		#macro TIP_MODULOS 8
		#macro TIP_RECONSTRUIR 9
		#macro TIP_MULA 10
		#macro TIP_PROCESADOR 11
		#macro TIP_INUTIL 12
		#macro TIP_ACUATICOS 13
		#macro TIP_CLIMA 14
		#macro TIP_URANIO 15
		#macro TIP_AGOTADO 16
		#macro TIP_AGUA_SALADA 17
		#macro TIP_REFINERIA 18
		#macro TIP_CAMPANNA 19
		#macro TIP_IMPERIO 20
		#macro TIP_CAPITAL 21
		#macro TIP_MAX 22
		#macro TIP_EDIFICIOS 10
		#macro TIP_ESPERA 300
		#macro TIP_LEJOS 800
		#macro TIP_LINEA 200
		#macro TIP_ANCHO 500
		#macro TIP_MARGEN 10
		#macro TIP_X 80
		#macro TIP_ALTURA 110
		#macro TIP_OPACIDAD 0.9
		#macro TIP_CERRAR 120
		#macro TIP_FRENTE 0.3
		#macro CONSEJOS_FIJOS 6
	#endregion
	#region CIERRE
		#macro fin_salir 0
		#macro fin_desconexion 1
		#macro fin_cerrar_juego 2
	#endregion
	#region DRON_INSTRUCCION
		#macro DRON_IDLE 0
		#macro DRON_BUSCAR_RSS 1
		#macro DRON_DEJAR_RSS 2
		#macro DRON_BUSCAR_INSTRUCCION 3
		#macro DRON_TARGET 4
		#macro DRON_MOVER 5
		#macro DRON_MINAR 6
		#macro DRON_ATACAR 7
		#macro DRON_REPARAR 8
		#macro DRON_RECONSTRUIR 9
		#macro DRON_CARGA_MAX 10
		#macro DRONES_TIPO 8
		#macro DRONES_MODULO 2
	#endregion
	#region NET
		#macro net_hello 0
		#macro net_welcome 1
		#macro net_construir 2
		#macro net_buscar_server 4
		#macro net_respuesta_buscar 5
		#macro net_timer 7
		#macro net_mover_dron 8
		#macro net_investigar 10
		#macro net_jugador_unido 11
		#macro net_jugador_ido 12
		#macro net_jugador_eliminado 13
		#macro net_server_break 14
		#macro net_error 15
		#macro net_expulsado 16
		#macro net_timeout 17
		#macro net_heartbeat 18
		#macro net_mensaje 19
		#macro net_set_instrucciones 20
		#macro net_mision_movimiento 21
		#macro net_mision_continuar 22
		#macro net_accion 23
	#endregion
	#region NET_ERROR
		#macro net_error_nombre_usado 0
		#macro net_error_server_lleno 1
	#endregion
	#region CAMBIO_in-game
		#macro cambio_construir 0
		#macro cambio_mover_dron 3
		#macro cambio_investigar 5
		#macro cambio_instrucciones 6
		#macro cambio_eliminar_jugador 7
		#macro cambio_jugador_unido 8
		#macro cambio_mision 9
		#macro cambio_accion 10
	#endregion
	#region ACCION
		#macro accion_oleada 0
		#macro accion_clima 1
		#macro accion_misil 2
		#macro accion_mision 3
		#macro accion_oleadas_alternar 4
		#macro accion_max 5
	#endregion
	#region EDIFICIO_INSTRUCCION
		//Instrucciones
		#macro cambio_instrucciones_add_comando 1
		#macro cambio_instrucciones_delete_comando 2
		#macro cambio_activar 3
		//Instrucciones Puerto de carga
		#macro cambio_instrucciones_cambio_recurso 4
		#macro cambio_instrucciones_cambio_input 5
		#macro cambio_instrucciones_cambio_output 6
		//Instrucciones procesador
		#macro cambio_instrucciones_set_variable 7
		#macro cambio_instruccion_copiar 8
		#macro cambio_instruccion_mover 9
		#macro cambio_instruccion_set 10
		#macro cambio_instruccion_next 11
		#macro cambio_vincular 12
		//Instrcciones extra
		#macro cambio_rotar_tunel 13
		#macro cambio_silo_target 14
		#macro cambio_vaciar_deposito 15
		#macro cambio_target_drones 16
		#macro cambio_edificio_modo 17
		#macro cambio_edificio_eliminar 18
		#macro cambio_edificio_modulo 19
	#endregion
	#region Clima
		#macro bioma_pradera 0
		#macro bioma_desierto 1
		#macro bioma_nieve 2
		#macro bioma_cueva 3
		#macro bioma_archipielago 4
		#macro CLIMA_ALPHA_ARCHIPIELAGO 0.3
		bioma = bioma_pradera
		bioma_list = ["Pradera", "Desierto", "Nieve", "Cueva", "Archipiélago"]
	#endregion
	#macro TILE_WIDTH 32
	#macro TILE_HEIGHT 28
	#macro LOGIC_DT (1 / 60)
	#macro U16_1 65535
	#macro CHUNK_WIDTH 4
	#macro CHUNK_HEIGHT 12
	DESFACE_A = [[0, 0, -1, -1, 0, 0], [1, 0, 0, 0, 0, 1]]
	DESFACE_B = [[-1, -2, -1, 1, 2, 1], [-1, -2, -1, 1, 2, 1]]
	CELDA_VECINA_U = [0, 1, -1, 0, 1]
	CELDA_VECINA_V = [0, 0, 1, 1, 1]
	DEFAULT_MAPS = ["Pradera", "Cuevas", "Desierto", "Nieve", "Islas"]
	DEFAULT_MAPS_L = ["praderas", "cuevas", "desierto", "nieve", "islas"]
	#macro IDIOMAS 3
	IDIOMA_NAME = ["en", "es", "ru"]
	angle_dir = [pi / 6, pi / 2, 5 * pi / 6, 7 * pi / 6, 3 * pi / 2, 11 * pi / 6]
	for(a = 0; a < 6; a++){
		COS_ANGLE_DIR[a] = cos(angle_dir[a])
		SIN_ANGLE_DIR[a] = sin(angle_dir[a])
	}
	//Dirección más conveniente según el ángulo del target de 30° en 30°
	preset_dir = [[0, 5, 1, 4, 2, 3], [0, 1, 5, 2, 4, 3]]
	for(a = 2; a < 12; a++){
		preset_dir[a] = array_create(6, 0)
		for(b = 0; b < 6; b++)
			array_set(preset_dir[a], b, (preset_dir[a & 1, b] + floor(a / 2)) mod 6)
	}
	DIGITS = array_create(256, false)
	for(a = 45; a < 58; a++)
		DIGITS[a] = true
	DIGITS[47] = false
	#macro MAX_JUGADORES 9
	#macro EQUIPOS 11 //MAX_JUGADORES + 2
	aliados = ds_grid_create(EQUIPOS, EQUIPOS)
	ds_grid_clear(aliados, true)
	for(a = 0; a < EQUIPOS; a++)
		aliados[# a, a] = false
	//Jugadores predeterminados
	#macro JUGADOR_SALVAJE 0
	#macro JUGADOR_IA 1
#endregion
#region debug
	debug_frame_time = false
	debug_frame_time_value = 0
	debug_frame_time_value_2 = 0
	REPRODUCIENDO = false
	sim_seed = [irandom(100000), irandom(100000)]
	GRABANDO = false
	CARGANDO = false
	buffer_grabacion = buffer_create(0, buffer_grow, 1)
	grabacion_pos = 0
	grabacion_size = 0
#endregion
DEVISE = (os_type = os_windows or os_type = os_macosx or os_type = os_linux)
#region GET_SIZE
	GET_SIZE = [
		[//bmod = 0
			[//dir = 0
			[0,0],
			[0,0,0,2,0,1],
			[0,0,0,-1,0,-2,-1,-1,-1,1,0,2,0,1],
			[0,0,0,-1,0,-2,-1,-1,-1,1,0,2,-1,3,0,4,0,3,0,1,1,2,1,0],
			[0,0,0,-1,1,-2,0,-3,0,-2,0,-4,-1,-3,-1,-1,-1,-2,-1,0,-1,1,-1,2,-1,3,0,2,0,4,0,3,0,1,1,2,1,0],
			[0,0,0,-1,0,-2,-1,-1,-1,1,0,2,-1,3,0,4,0,3,0,1,1,2,1,0,0,5,1,4,1,3,1,1,1,-1,1,-2,0,-3,0,-4,-1,-3,-1,-2,-1,0,-1,2,-1,4,-1,5,0,6],
			[0,0,0,-1,1,-2,1,-1,1,-3,1,-4,0,-3,0,-2,0,-4,0,-5,0,-6,-1,-5,-1,-3,-1,-1,-1,-2,-1,-4,-2,-3,-2,-1,-1,0,-1,1,-1,2,-2,1,-2,3,-1,4,-1,3,0,2,0,4,-1,5,0,6,0,5,0,3,0,1,1,2,1,4,1,3,1,1,1,0]
			],[//dir = 1
			[0,0],
			[0,0,-1,1,0,2],
			[0,0,0,-1,0,-2,-1,-1,-1,1,0,2,0,1],
			[0,0,-1,1,0,2,0,-2,-1,-1,-1,0,-1,2,-1,3,0,4,0,3,0,1,0,-1],
			[0,0,0,-1,1,-2,0,-3,0,-2,0,-4,-1,-3,-1,-1,-1,-2,-1,0,-1,1,-1,2,-1,3,0,2,0,4,0,3,0,1,1,2,1,0],
			[0,0,-1,1,0,2,0,-2,-1,-1,-1,0,-1,2,-1,3,0,4,0,3,0,1,0,-1,0,5,1,4,1,2,1,0,1,-2,0,-3,0,-4,-1,-3,-1,-2,-2,-1,-2,1,-2,3,-1,4,-1,5,0,6],
			[0,0,0,-1,1,-2,1,-1,1,-3,1,-4,0,-3,0,-2,0,-4,0,-5,0,-6,-1,-5,-1,-3,-1,-1,-1,-2,-1,-4,-2,-3,-2,-1,-1,0,-1,1,-1,2,-2,1,-2,3,-1,4,-1,3,0,2,0,4,-1,5,0,6,0,5,0,3,0,1,1,2,1,4,1,3,1,1,1,0]
		]],[//bmod = 1
			[//dir = 0
			[0,0],
			[0,0,0,2,1,1],
			[0,0,1,-1,0,-2,0,-1,0,1,0,2,1,1],
			[0,0,1,-1,0,-2,0,-1,0,1,0,2,0,3,0,4,1,3,1,1,1,2,1,0],
			[0,0,1,-1,1,-2,1,-3,0,-2,0,-4,0,-3,0,-1,-1,-2,-1,0,0,1,-1,2,0,3,0,2,0,4,1,3,1,1,1,2,1,0],
			[0,0,1,-1,0,-2,0,-1,0,1,0,2,0,3,0,4,1,3,1,1,1,2,1,0,1,5,1,4,2,3,2,1,2,-1,1,-2,1,-3,0,-4,0,-3,-1,-2,-1,0,-1,2,-1,4,0,5,0,6],
			[0,0,1,-1,1,-2,2,-1,2,-3,1,-4,1,-3,0,-2,0,-4,1,-5,0,-6,0,-5,0,-3,0,-1,-1,-2,-1,-4,-1,-3,-1,-1,-1,0,0,1,-1,2,-1,1,-1,3,-1,4,0,3,0,2,0,4,0,5,0,6,1,5,1,3,1,1,1,2,1,4,2,3,2,1,1,0]
			],[//dir = 1
			[0,0],
			[0,0,0,1,0,2],
			[0,0,1,-1,0,-2,0,-1,0,1,0,2,1,1],
			[0,0,0,1,0,2,0,-2,0,-1,-1,0,-1,2,0,3,0,4,1,3,1,1,1,-1],
			[0,0,1,-1,1,-2,1,-3,0,-2,0,-4,0,-3,0,-1,-1,-2,-1,0,0,1,-1,2,0,3,0,2,0,4,1,3,1,1,1,2,1,0],
			[0,0,0,1,0,2,0,-2,0,-1,-1,0,-1,2,0,3,0,4,1,3,1,1,1,-1,1,5,1,4,1,2,1,0,1,-2,1,-3,0,-4,0,-3,-1,-2,-1,-1,-1,1,-1,3,-1,4,0,5,0,6],
			[0,0,1,-1,1,-2,2,-1,2,-3,1,-4,1,-3,0,-2,0,-4,1,-5,0,-6,0,-5,0,-3,0,-1,-1,-2,-1,-4,-1,-3,-1,-1,-1,0,0,1,-1,2,-1,1,-1,3,-1,4,0,3,0,2,0,4,0,5,0,6,1,5,1,3,1,1,1,2,1,4,2,3,2,1,1,0]
		]]]
	SIZE_2_5 = [
		[//bmod = 0
		[0,0,0,2,0,1,0,-1],
		[0,0,0,1,0,-1,0,-2],
		[0,0,0,-1,0,-2,-1,-1],
		[0,0,0,-2,-1,-1,-1,1],
		[0,0,-1,-1,-1,1,0,2],
		[0,0,-1,1,0,2,0,1]
		],[//bmod = 1
		[0,0,0,2,1,1,1,-1],
		[0,0,1,1,1,-1,0,-2],
		[0,0,1,-1,0,-2,0,-1],
		[0,0,0,-2,0,-1,0,1],
		[0,0,0,-1,0,1,0,2],
		[0,0,0,1,0,2,1,1]
	]]
#endregion
#region GET_ARROUND
	GET_ARROUND = [
		[//bmod = 0
			[//dir = 0
			[0,-1,0,-2,-1,-1,-1,1,0,2,0,1],
			[0,-1,0,-2,-1,-1,-1,1,-1,3,0,4,0,3,1,2,1,0],
			[1,-2,0,-3,0,-4,-1,-3,-1,-2,-1,0,-1,2,-1,3,0,4,0,3,1,2,1,0],
			[0,5,1,4,1,3,1,1,1,-1,1,-2,0,-3,0,-4,-1,-3,-1,-2,-1,0,-1,2,-1,4,-1,5,0,6],
			[1,-1,1,-3,1,-4,0,-5,0,-6,-1,-5,-1,-4,-2,-3,-2,-1,-2,1,-2,3,-1,4,-1,5,0,6,0,5,1,4,1,3,1,1]
			],[//dir = 1
			[0,-1,0,-2,-1,-1,-1,1,0,2,0,1],
			[0,1,0,-1,0,-2,-1,-1,-1,0,-1,2,-1,3,0,4,0,3],
			[1,-2,0,-3,0,-4,-1,-3,-1,-2,-1,0,-1,2,-1,3,0,4,0,3,1,2,1,0],
			[0,5,1,4,1,2,1,0,1,-2,0,-3,0,-4,-1,-3,-1,-2,-2,-1,-2,1,-2,3,-1,4,-1,5,0,6],
			[1,-1,1,-3,1,-4,0,-5,0,-6,-1,-5,-1,-4,-2,-3,-2,-1,-2,1,-2,3,-1,4,-1,5,0,6,0,5,1,4,1,3,1,1]
		]],[//bmod = 1
			[//dir = 0
			[1,-1,0,-2,0,-1,0,1,0,2,1,1],
			[1,-1,0,-2,0,-1,0,1,0,3,0,4,1,3,1,2,1,0],
			[1,-2,1,-3,0,-4,0,-3,-1,-2,-1,0,-1,2,0,3,0,4,1,3,1,2,1,0],
			[1,5,1,4,2,3,2,1,2,-1,1,-2,1,-3,0,-4,0,-3,-1,-2,-1,0,-1,2,-1,4,0,5,0,6],
			[2,-1,2,-3,1,-4,1,-5,0,-6,0,-5,-1,-4,-1,-3,-1,-1,-1,1,-1,3,-1,4,0,5,0,6,1,5,1,4,2,3,2,1]
			],[//dir = 1
			[1,-1,0,-2,0,-1,0,1,0,2,1,1],
			[1,1,1,-1,0,-2,0,-1,-1,0,-1,2,0,3,0,4,1,3],
			[1,-2,1,-3,0,-4,0,-3,-1,-2,-1,0,-1,2,0,3,0,4,1,3,1,2,1,0],
			[1,5,1,4,1,2,1,0,1,-2,1,-3,0,-4,0,-3,-1,-2,-1,-1,-1,1,-1,3,-1,4,0,5,0,6],
			[2,-1,2,-3,1,-4,1,-5,0,-6,0,-5,-1,-4,-1,-3,-1,-1,-1,1,-1,3,-1,4,0,5,0,6,1,5,1,4,2,3,2,1]
		]]]
	GET_ARROUND_2_5 = [
		[//bmod = 0
		[-1,-1,-1,1,-1,3,0,4,0,3,1,2,1,0,1,-2,0,-3,0,-2],
		[-1,1,0,2,0,3,1,2,1,0,1,-2,0,-3,0,-4,-1,-3,-1,-1],
		[0,2,0,1,1,0,1,-2,0,-3,0,-4,-1,-3,-1,-2,-1,0,-1,1],
		[0,1,0,-1,0,-3,0,-4,-1,-3,-1,-2,-1,0,-1,2,-1,3,0,2],
		[0,-1,0,-2,-1,-3,-1,-2,-1,0,-1,2,-1,3,0,4,0,3,0,1],
		[0,-2,-1,-1,-1,0,-1,2,-1,3,0,4,0,3,1,2,1,0,0,-1]
		],[//bmod = 1
		[0,-1,0,1,0,3,0,4,1,3,1,2,1,0,1,-2,1,-3,0,-2],
		[0,1,0,2,1,3,1,2,1,0,1,-2,1,-3,0,-4,0,-3,0,-1],
		[0,2,1,1,1,0,1,-2,1,-3,0,-4,0,-3,-1,-2,-1,0,0,1],
		[1,1,1,-1,1,-3,0,-4,0,-3,-1,-2,-1,0,-1,2,0,3,0,2],
		[1,-1,0,-2,0,-3,-1,-2,-1,0,-1,2,0,3,0,4,1,3,1,1],
		[0,-2,0,-1,-1,0,-1,2,0,3,0,4,1,3,1,2,1,0,1,-1]
	]]
#endregion
#region NEXT_TO_CINTA_GRANDE
	next_to_cinta_grande = [[
		[0,-1,1,0,1,2,0,3],
		[1,-1,1,0,1,2,1,3],
		[-1,-1,0,-2,0,-1,0,1],
		[1,1,1,-1,0,-2,0,-1],
		[-1,-1,-1,1,0,-2,0,-1],
		[1,-1,0,-2,0,-1,0,1]
	],[//b mod 2 = 0
		[-1,-1,-1,0,-1,2,-1,3],
		[0,-1,-1,0,-1,2,0,3],
		[-1,1,-1,3,0,4,0,3],
		[0,1,0,3,0,4,1,3],
		[-1,3,0,4,0,3,0,1],
		[0,3,0,4,1,3,1,1]
	]]
#endregion
BROWSER = (os_browser = browser_not_a_browser)
#macro PANTALLA_ASPECTO_MIN 1.25
#macro PANTALLA_ASPECTO_MAX 2.4
pantalla_ancho_base = room_width
pantalla_alto_base = room_height
pantalla_browser_ancho = 0
pantalla_browser_alto = 0
if DEVISE{
	font_normal = ft_letra
	font_titulo = ft_titulo
}
else{
	font_normal = ft_letra_android
	font_titulo = ft_titulo_android
}
draw_set_font(font_normal)
FIRST_TIME = not file_exists("settings.ini")
ini_open("settings.ini")
#region Controles
	CONTROL_LEFT = ini_read_real("Controles", 0, ord("A"))
	CONTROL_RIGHT = ini_read_real("Controles", 1, ord("D"))
	CONTROL_UP = ini_read_real("Controles", 2, ord("W"))
	CONTROL_DOWN = ini_read_real("Controles", 3, ord("S"))
	CONTROL_PAUSE = ini_read_real("Controles", 4, vk_space)
	CONTROL_MENU = ini_read_real("Controles", 5, vk_escape)
	CONTROL_MUSIC = ini_read_real("Controles", 6, ord("M"))
	CONTROL_WAVES = ini_read_real("Controles", 7, ord("N"))
	CONTROL_HIDEUI = ini_read_real("Controles", 8, vk_f1)
	CONTROL_INFO = ini_read_real("Controles", 9, ord("U"))
	CONTROL_FLOW = ini_read_real("Controles", 10, ord("L"))
	CONTROL_ENCICLOPEDIA = ini_read_real("Controles", 11, ord("Y"))
	CONTROL_ROTAR = ini_read_real("Controles", 12, ord("R"))
	CONTROL_REPARAR = ini_read_real("Controles", 13, ord("Q"))
	CONTROL_REDES = ini_read_real("Controles", 14, ord("O"))
	CONTROL_FLUJO = ini_read_real("Controles", 15, ord("I"))
	CONTROL_BLUEPRINT = ini_read_real("Controles", 16, ord("K"))
	CONTROL_TAB = ini_read_real("Controles", 17, vk_tab)
	CONTROL_USADAS = [CONTROL_LEFT, CONTROL_RIGHT, CONTROL_UP, CONTROL_DOWN, CONTROL_PAUSE, CONTROL_MENU, CONTROL_MUSIC, CONTROL_WAVES, CONTROL_HIDEUI, CONTROL_INFO,
		CONTROL_FLOW, CONTROL_ENCICLOPEDIA, CONTROL_ROTAR, CONTROL_REPARAR, CONTROL_REDES, CONTROL_FLUJO, CONTROL_BLUEPRINT, CONTROL_TAB]
	CONTROL_NOMBRE = ["Izquierda", "Derecha", "Arriba", "Abajo", "Pausa", "Menú", "Activar Sonido", "Activar Oleadas", "Esconder Interfaz", "Mostrar Información", "Mostrar vectores",
		"Enciclopedia", "Rotar edificio", "Reconstruir edificios", "Mostrar Redes", "Mostrar Flujos", "Crear Planos", "Ver Jugadores"]
	CONTROL_MAX = array_length(CONTROL_NOMBRE)
#endregion
#region Settings
	sonido = bool(ini_read_real("", "sonido", 1))
	musica = bool(ini_read_real("", "musica", 1))
	info = bool(ini_read_real("", "info", 0))
	grafic_tile_animation = bool(ini_read_real("", "grafic_tile_animation", 1))
	grafic_luz = bool(ini_read_real("", "grafic_luz", 0))
	grafic_humo = bool(ini_read_real("", "grafic_humo", 1))
	grafic_energia = bool(ini_read_real("", "grafic_energia", 1))
	auto_guardado = bool(ini_read_real("", "auto_guardado", 1))
	online_nombre = ini_read_string("", "online_nombre", $"jugador_{irandom(255)}")
	idioma = ini_read_real("", "Idioma", 0)
	window_set_fullscreen(bool(ini_read_real("", "fullscreen", 1)))
	grafic_hideui = false
#endregion
#region Tips
	tip_visto = array_create(TIP_MAX, false)
	tip_pendientes = TIP_MAX
	tip_actual = -1
	campanna_tip = -1
	tip_espera = 0
	tip_indice = 0
	tip_inicio = 0
	tip_boton = DEVISE ? 8 : 32
	consejos_orden = array_create(CONSEJOS_FIJOS, 0)
	for(a = CONSEJOS_FIJOS - 1; a >= 0; a--)
		consejos_orden[a] = a
	for(a = 0; a < TIP_MAX; a++)
		if bool(ini_read_real("Tips", string(a), 0)){
			tip_visto[a] = true
			tip_pendientes--
			array_push(consejos_orden, CONSEJOS_FIJOS + a)
		}
#endregion
medallas = array_create(6)
len = array_length(DEFAULT_MAPS)
for(a = 0; a < len; a++){
	medallas[a] = array_create(3, false)
	for(b = 0; b < 3; b++){
		c = ini_read_real("Medallas", $"{a},{b}", 0)
		if c > 12092000 and (c mod (12092000 + (a + 1) * (b + 10))) = 1
			array_set(medallas[a], b, true)
	}
	if BROWSER
		default_maps_image[a] = sprite_add($"{DEFAULT_MAPS[a]}.png", 1, false, false, 0, 0)
}
ini_close()
save_files = array_create(0, "")
save_files_png = array_create(0, spr_hexagono)
if BROWSER{
	if not directory_exists("Saves")
		directory_create("Saves")
	if not directory_exists("Codes")
		directory_create("Codes")
	if not directory_exists("Scenarios")
		directory_create("Scenarios")
	if not directory_exists("Blueprints")
		directory_create("Blueprints")
	if not directory_exists("Tutorial")
		directory_create("Tutorial")
	if not directory_exists("Grabaciones")
		directory_create("Grabaciones")
}
else
	default_maps_image = [spr_preset_maps_pradera, spr_preset_maps_cuevas, spr_preset_maps_desierto, spr_preset_maps_nieve, spr_preset_maps_islas]
save_codes = array_create(0, "")
L = {}
#region Metadatos
	menu = MENU_PRINCIPAL
	cursor = cr_arrow
	deslizante_id = -1
	xsize = 128
	ysize = 256
	xsizeplus = xsize + 1
	ysizeplus = ysize + 1
	chunk_xsize = ceil(xsize / CHUNK_WIDTH)
	chunk_ysize = ceil(ysize / CHUNK_HEIGHT)
	prev_x = 0
	prev_y = 0
	mx_clic = 0
	my_clic = 0
	show_menu = false
	show_menu_build = undefined
	pausa = 0
	edificio_count = 0
	energia_solar = 1
	flow = 0
	build_index = -1
	build_size = 1
	build_dir = 0
	build_dir_camino = 0
	build_able = false
	editor_herramienta = 0
	last_mx = -1
	last_my = -1
	build_list = array_create(0, 0)
	build_list_arround = array_create(0, 0)
	build_menu = 0
	build_agua = false
	build_agua_x = -1
	build_agua_y = -1
	menu_x = 0
	menu_y = 0
	clicked = false
	menu_array = array_create(0, 0)
	cheat = false
	zoom = 1
	zooming = 1
	camx = (xsize * 48 - room_width) / 2
	camy = (ysize * 14 - room_height) / 2
	oleada_count = 0
	#macro OLEADA_CUADRATICO 0.05
	#macro OLEADA_FUERZA_MAX 150
	keyboard_step = 0
	pre_build_list = array_create(0, [0, 0])
	pre_build_list_cruce = array_create(0, false)
	sprite_boton_text = ""
	editor_menu = 0
	prev_get_keyboard_string = -1
	get_keyboard_string = -1
	get_keyboard_cursor = 0
	get_keyboard_text = ""
	oleadas = true
	oleadas_tiempo_primera = 210
	oleadas_tiempo = 75
	null_efecto = add_efecto()
	efectos = array_create(0, null_efecto)
	text_x = 0
	text_y = 0
	enciclopedia = 0
	enciclopedia_item = 0
	null_humo = add_particula(0, 0, 0, 0, 0, 0, 0)
	humos = array_create(0, null_humo)
	viento_dir = random(2 * pi)
	viento_mag = random_range(0.5, 1)
	null_fuego = add_particula(0, 0, 0, 0, 0, 0, 0)
	fuegos = array_create(0, null_fuego)
	mina = 0
	minb = 0
	maxa = 0
	maxb = 0
	min_chunka = 0
	min_chunkb = 0
	max_chunka = 0
	max_chunkb = 0
	world_minx = 0
	world_maxx = 0
	world_miny = 0
	world_maxy = 0
	SONIDOS = [snd_motor, snd_maquina, snd_horno, snd_taladro]
	SONIDOS_MAX = array_length(SONIDOS)
	MUSICA = [snd_theme_1, snd_theme_2, snd_theme_3, snd_theme_4, snd_theme_5]
	MUSICA_MAX = array_length(MUSICA)
	volumen = array_create(SONIDOS_MAX, 0)
	sonido_id = array_create(SONIDOS_MAX)
	for(a = 0; a < SONIDOS_MAX; a++){
		sonido_id[a] = audio_play_sound(SONIDOS[a], 1, true)
		audio_pause_sound(sonido_id[a])
	}
	input_layer = 0
	oleadas_timer = 0
	multiplicador_vida_enemigos = 75
	permitir_nuclear = true
	save_file = ""
	codigo_file = ""
	caracteres_invalidos = ["\\", "/", ":", "*", "?", "\"", "<", ">", "|"]
	editor_seed = random_get_seed()
	editor_instrucciones = array_create(0, array_create(6, 0))
	draw_boton_text_counter = 0
	editor_xpos = 0
	editor_ypos = 0
	editor_array_name = array_create(0, "")
	editor_array = array_create(0, 0)
	editor_max_height = DEVISE ? 25 : 8
	editor_item_size = DEVISE ? 20 : 64
	lista_filas = DEVISE ? 25 : 8
	editor_list = false
	editor_prev_xsize = xsize
	editor_prev_ysize = ysize
	nuclear_x = 0
	nuclear_y = 0
	nuclear_step = 0
	win = 0
	win_step = 0
	timer = 0
	misiones_pasadas = 0
	recursos_obtenidos = array_create(0, 0)
	recursos_obtenidos_time = array_create(0, array_create(0, 0))
	recursos_obtenidos_time_temp = array_create(0, 0)
	energia_producida = array_create(0, 0)
	energia_producida_time = 0
	energia_consumida = array_create(0, 0)
	energia_consumida_time = 0
	energia_perdida = array_create(0, 0)
	energia_perdida_time = 0
	#region Conteo y puntaje de cada equipo
		#macro CONTEO_EDIFICIOS 0
		#macro CONTEO_EDIFICIOS_PERDIDOS 1
		#macro CONTEO_DRONES 2
		#macro CONTEO_DRONES_PERDIDOS 3
		#macro CONTEO_DMG 4
		#macro CONTEO_CURADO 5
		#macro CONTEO_TECNOLOGIAS 6
		#macro CONTEO_ENERGIA 7
		#macro CONTEO_ENERGIA_PERDIDA 8
		#macro CONTEO_MAX 9
		jugador_conteo = ds_grid_create(EQUIPOS, CONTEO_MAX)
		ds_grid_clear(jugador_conteo, 0)
		jugador_producido = -1
		#macro PUNTAJE_ECONOMIA 0
		#macro PUNTAJE_TECNOLOGIA 1
		#macro PUNTAJE_TERRITORIO 2
		#macro PUNTAJE_MILITAR 3
		#macro PUNTAJE_TOTAL 4
		#macro PUNTAJE_MAX 5
		#macro PUNTAJE_ESPERA 60
		#macro PUNTAJE_EXPONENTE 1.2
		#macro PUNTOS_RECURSO 0.1
		#macro PUNTOS_PRIMERO 100
		#macro PUNTOS_ENERGIA 20
		#macro PUNTOS_TECNOLOGIA 10
		#macro PUNTOS_CHUNK 10
		#macro PUNTOS_DMG 100
		#macro PUNTOS_EDIFICIOS 200
		#macro PUNTOS_DRONES 200
		#macro MISION_TIEMPO_ALERTA 18000
		puntaje = array_create(EQUIPOS, array_create(PUNTAJE_MAX, 0))
		for(a = 0; a < EQUIPOS; a++)
			puntaje[a] = array_create(PUNTAJE_MAX, 0)
	#endregion
	tutorial = 0
	get_file = 0
	tecnologia = true
	tecnologia_precio_multiplicador = 1
	acumulator = 0
	deslizante = array_create(2, 0)
	modo_misiones = false
	mapa = -1
	dificultad = 0
	clic_sound = false
	partidas = array_create(0, "")
	partidas_png = array_create(0, "")
	grabaciones = array_create(0, "")
	guardado = false
	hay_guardado = file_exists("last_save.save")
	chat = array_create(0, "")
	chat_time = array_create(0, 0)
	chat_text = ""
	chat_input = false
	temp_mx = 0
	temp_my = 0
	flow_max = 8
	liquido_choose = 0
	liquido_choose_array = array_create(0, 0)
	comprable = true
	comprable_texto = ""
	draw_once = true
	light_surface = surface_create(room_width, room_height)
	spawn_x = 0
	spawn_y = 0
	pausa_setting = 0
	pausa_controles = -1
	game_mode = 0
	dron_counter = 0
	clima = 0
	clima_change = irandom_range(6_000, 12_000)
	clima_step = 0
	#macro CLIMA_FUNDIDO 240
	clima_volumen = 0
	clima_sonido = -1
	clima_vision = 1
	clima_array = array_create(200, 0)
	fuegos_color = array_create(50)
	for(a = 0; a < 50; a++)
		fuegos_color[a] = make_color_hsv(a, 127, 255)
	null_surface = -1
	fondo_pool = array_create(0, null_surface)
	#macro REPAIR_SIZE 7
	repair_array = array_create(EQUIPOS)
	for(a = 0; a < EQUIPOS; a++)
		repair_array[a] = array_create(0, 0)
#endregion
#region Misiones
	null_mision = def_mision()
	misiones = array_create(0, null_mision)
	mision = def_mision()
	mision_camara_step = 0
	mision_camera_x_start = 0
	mision_camera_y_start = 0
	mision_texto_victoria = "Todos los objetivos cumplidos"
	mision_texto_victoria_idioma = array_create(IDIOMAS, "")
	mision_actual = -1
	mision_counter = array_create(EQUIPOS, 0)
	mision_continuar = -1
	accion_activa = array_create(accion_max, false)
	mision_current_tiempo = 0
	mision_choosing_coord = false
	mision_choosing_coord_tipo = 0
	mision_choosing_coord_i = 0
	mision_text = 0
	mision_text_hide = false
	#macro idm_sin_objetivo 0
	#macro idm_conseguir 1
	#macro idm_tener_acumulado 2
	#macro idm_cargar_edificio 3
	#macro idm_construir 4
	#macro idm_tener_construido 5
	#macro idm_destruir_edificio 6
	#macro idm_sobrevivir_oleadas 7
	#macro idm_apretar_ADWS 8
	objetivos_nombre[idm_sin_objetivo] = "sin objetivo"
	objetivos_nombre[idm_conseguir] = "conseguir"
	objetivos_nombre[idm_tener_acumulado] = "tener almacenado"
	objetivos_nombre[idm_cargar_edificio] = "cargar edificio"
	objetivos_nombre[idm_construir] = "construir"
	objetivos_nombre[idm_tener_construido] = "tener construido"
	objetivos_nombre[idm_destruir_edificio] = "destruir edificio"
	objetivos_nombre[idm_sobrevivir_oleadas] = "sobrevivir a"
	objetivos_nombre[idm_apretar_ADWS] = "apretar ADWS"
#endregion
#region Procesador
	PROCESADOR_INSTRUCCIONES_LENGTH = [1, 4, 5, 7, 8, 7, 6, 6, 7, 16]
	procesador_default_instruccion = [
		[0],
		[1, 0, 1, 0],
		[2, 0, 3, 1, 1],
		[3, 0, 0, 0, 0, 1, 1],
		[4, 0, 0, 2, 1, 0, 1, 0],
		[5, 0, 0, 0, 0, 1, 1],
		[6, 1, 1, 0, 1, 0],
		[7, 0, 0, 1, 1, 1],
		[8, 0, 0, 0, 1, 1, 1],
		[9, 1, 1, 1, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0]]
	procesador_instrucciones_nombre = [
		"Continuar",
		"Asignar variable",
		"Operaciones de una variable",
		"Operaciones de dos variables",
		"Saltar a línea",
		"Leer información de edificio",
		"Controlar edificio",
		"Leer datos de Memoria",
		"Escribir datos a Memoria",
		"Dibujar a Pantalla"]
	procesador_instrucciones_descripcion = [
		"Esta instrucción no hace nada, sirve para hacer pasar tiempo en un procesador",
		"Esta instrucción permite darle un valor (número o texto) a una variable del procesador",
		"Esta instrucción permite modificar una variable del procesador",
		"Esta instrucción permite operar dos variables del procesador y obtener el resultado",
		"Esta instrucción tiene una condición que, si se cumple, el ciclo de proceso salta a la línea elegida",
		"Esta instrucción lee información de alguno de los edificios vinculados al procesador",
		"Esta instrucción permite controlar alguno de los edificios vinculados al procesador",
		"Esta instrucción permite leer una variable de otro procesador o memoria",
		"Esta instrucción permite escribir una variable a otro procesador, mensaje o memoria",
		"Esta instrucción permite entregar comandos de dibujo a una pantalla vinculada"]
	len = array_length(procesador_instrucciones_descripcion)
	for(a = 0; a < len; a++)
		procesador_instrucciones_descripcion[a] = text_wrap(procesador_instrucciones_descripcion[a], 400)
	procesador_add = false
	procesador_move = -1
	procesador_nombres_1var = ["sin", "cos", "tan", "random", "floor", "round", "ceil", "sqr", "sqrt", "pi"]
	procesador_nombres_2var = [" + ", " - ", " * ", " / ", " div ", " mod ", " or ", " and ", " xor ", " << ", " >> ", " power "]
	procesador_nombres_read_data = ["eneabled", "carga", "líquido tipo", "líquido almacen", "líquido capacidad", "líquido produccion", "líquido consumo", "energía almacenada", "energía capacidad", "energía producida", "energía consumida", "mode", "select"]
	procesador_nombres_draw = ["Clear", "Draw_flush", "Color grb", "Color hsv", "Rectangle", "Line", "Triangle", "Circle", "Text", "Point"]
	procesador_draw_campos = [array_create(0, ""), array_create(0, ""), ["R", "G", "B"], ["H", "S", "V"], ["X", "Y", "width", "height"], ["X1", "Y1", "X2", "Y2"], ["X1", "Y1", "X2", "Y2", "X3", "Y3"], ["X", "Y", "radio"], ["X", "Y", "text"], ["X", "Y"]]
	procesador_link_handle = -1
#endregion
#region SERVER
	server = -1
	online = false
	socket = network_create_socket(network_socket_tcp)
	udp_socket = network_create_socket(network_socket_udp)
	server_ip = "192.168.1.x"
	servidor = false
	server_jugadores = array_create(MAX_JUGADORES, -1)
	server_jugadores_nombre = array_create(MAX_JUGADORES, "")
	server_jugadores_nombre[0] = online_nombre
	server_jugadores_timeout = array_create(MAX_JUGADORES, 0)
	mapa_editado = false
	null_cambio = {
		step : 0,
		tipo : -1,
		data : {}
	}
	cambios = array_create(0, null_cambio)
	server_timer = 0
	#macro LAG 10
	#macro TIMEOUT_AVISO 60
	#macro TIMEOUT_EXPULSION 300
	#macro TIMEOUT_GRACIA_UNION 600
	#macro TIMEOUT_CLIENTE 600
	server_udp = -1
	server_yendose = false
	server_sync_counter = 0
	server_pvp = false
	server_buscando_lan = false
	server_buscando_lan_step = 0
	EQUIPO_COLOR = [ #bfbfbf, #ff0000, #0000ff, #00ff00, #ffff00, #ff00ff, #00ffff, #ffffff, #000000, #7f0000, #007f00, #00007f, #7f7f00, #7f007f, #007f7f]
	jugador = 2
	EQUIPO_LIMIT = 3
	equipos_derrotados = array_create(0, 0)
	pvp_rivales = false
#endregion
#region UI
	#macro ui_fondo #282828
	#macro ui_panel_secundario #383838
	#macro ui_borde #606060
	#macro ui_sombra #141414
	#macro ui_texto #E9E9E9
	#macro ui_boton_verde #448A20
	#macro ui_boton_verde_hover #366E1A
	#macro ui_boton_azul #A3620A
	#macro ui_boton_azul_hover #A0410D
	#macro ui_boton_gris #606060
	#macro ui_boton_gris_hover #4D4D4D
	#macro ui_boton_rojo #A00000
	#macro ui_boton_rojo_hover #800000
	#macro ui_verde 0
	#macro ui_azul 1
	#macro ui_gris 2
	#macro ui_rojo 3
	ui_boton_color = [ui_boton_verde, ui_boton_azul, ui_boton_gris, ui_boton_rojo]
	ui_boton_color_hover = [ui_boton_verde_hover, ui_boton_azul_hover, ui_boton_gris_hover, ui_boton_rojo_hover]
	#macro ui_color_energia #FFF899
	#macro ui_color_flujo #7ACDC8
	#macro ui_color_reciclaje #00A651
	#macro ui_color_reparadora #00FF00
	#macro ui_color_lava #FAAD81
	#macro ui_color_nuclear #F0BA32
	#macro ui_color_procesador #BD8CBF
	#macro ui_height string_height("A")
	card_array = array_create(256, 0)
	card_count = 0
	#macro TEXTO_PAD 4
	#macro TEXTO_CACHE_MAX 128
	#macro TEXTO_PALABRA 0
	#macro TEXTO_SALTO 2
	#macro TEXTO_COLOR 3
	#macro TEXTO_SPRITE 4
	#macro TEXTO_BOTON 5
	#macro TEXTO_FIN_BOTON 6
	#macro TEXTO_ENLACE 7
	texto_cache = ds_map_create()
	texto_cache_previa = ds_map_create()
	texto_sprites = ds_map_create()
	_sprites = asset_get_ids(asset_sprite)
	len = array_length(_sprites)
	for(a = 0; a < len; a++)
		texto_sprites[? sprite_get_name(_sprites[a])] = _sprites[a]
	texto_colores = ds_map_create()
	_nombres = ["red", "white", "black", "gray", "ltgray", "dkgray", "silver", "yellow", "orange", "green", "lime", "olive", "blue", "navy", "aqua", "teal", "fuchsia", "purple", "maroon",
		"ui_fondo", "ui_panel_secundario", "ui_borde", "ui_sombra", "ui_texto", "ui_boton_verde", "ui_boton_azul", "ui_boton_gris", "ui_boton_rojo",
		"ui_color_energia", "ui_color_flujo", "ui_color_reciclaje", "ui_color_reparadora", "ui_color_lava", "ui_color_nuclear", "ui_color_procesador"]
	_valores = [c_red, c_white, c_black, c_gray, c_ltgray, c_dkgray, c_silver, c_yellow, c_orange, c_green, c_lime, c_olive, c_blue, c_navy, c_aqua, c_teal, c_fuchsia, c_purple, c_maroon,
		ui_fondo, ui_panel_secundario, ui_borde, ui_sombra, ui_texto, ui_boton_verde, ui_boton_azul, ui_boton_gris, ui_boton_rojo,
		ui_color_energia, ui_color_flujo, ui_color_reciclaje, ui_color_reparadora, ui_color_lava, ui_color_nuclear, ui_color_procesador]
	len = array_length(_nombres)
	for(a = 0; a < len; a++)
		texto_colores[? _nombres[a]] = _valores[a]
#endregion
#region Blueprint
	blueprint_mod2 = false
	blueprint_safe = false
	blueprint_mina = 0
	blueprint_maxa = 0
	blueprint_minb = 0
	blueprint_maxb = 0
	null_blueprint = {
		construible : true,
		a : 0,
		b : 0,
		index : 0,
		dir : 0,
		rot0 : 0,
		rot4: 0,
		rot5 : 0
	}
	blueprint = array_create(0, null_blueprint)
	blueprints_image = array_create(0, spr_hexagono)
#endregion
#region Android
	android_mouse_x = -1
	android_mouse_y = -1
	android_camx = camx
	android_camy = camy
	android_zoom = zoom
	android_mouse_dis = 0
	android_hovering = false
	android_zooming = false
	android_building = false
	android_clic = false
	#macro TOQUE_UMBRAL 20
	#macro RUEDA_CENTRO 50
	#macro RUEDA_LIQUIDO 60
	#macro HERRAMIENTA_CERRADA -1
	#macro HERRAMIENTA_BARRA 0
	#macro HERRAMIENTA_DEMOLER 1
	#macro HERRAMIENTA_COMANDO 2
	#macro HERRAMIENTA_RECONSTRUIR 3
	#macro HERRAMIENTA_PLANOS 4
	toque_x = 0
	toque_y = 0
	toque_presionado = false
	toque_soltado = false
	toque_activo = false
	toque_movido = false
	toque_ui = false
	toque_min_x = 0
	toque_min_y = 0
	toque_max_x = 0
	toque_max_y = 0
	panel_inicio_x = 0
	panel_inicio_y = 0
	editor_panel_ancho = DEVISE ? 200 : 300
	editor_panel_celda = DEVISE ? 36 : 56
	editor_panel_filas = DEVISE ? 8 : 6
	editor_panel_scroll = 0
	herramienta = HERRAMIENTA_CERRADA
	rueda_toque = false
	scroll_inicio = 0
	reparando = false
	planeando = false
#endregion
#region IA
	#region Structs
		null_linea = ia_crear_linea(undefined, 0, array_create(0, array_create(0, 0)), 0, 0, 0, 0, 0, 0)
		null_yacimiento = ia_crear_yacimiento(0, array_create(0, 0))
		null_paso = {
			dir : 0,
			ea : 0,
			eb : 0,
			sa : 0,
			sb : 0,
			a : 0,
			b : 0,
			largo : 0
		}
		null_central = {
			fuentes : array_create(0, 0),
			sobra : 0
		}
		null_zona = {
			t : 0,
			c : array_create(0, 0),
			d : 0,
			fin : -1
		}
		null_proceso = {
			usa : array_create(0, array_create(0, 0)),
			da : array_create(0, 0),
			modo : -1,
			liquido : -1
		}
		null_sitio = {
			a : 0,
			b : 0,
			dir : 0,
			ea : 0,
			eb : 0,
			edir : 0,
			salidas : array_create(0, 0)
		}
		null_plantilla = {
			piezas : array_create(0, array_create(4, 0)),
			boca : 0,
			toma : 0,
			desecho : -1,
			salida : array_create(0, 0),
			reserva : array_create(0, 0),
			liquido : -1,
			bombas : 0,
			evaporar : false
		}
		null_nodo = {
			index : 0,
			grupo : 0,
			tactica : false,
			construir_id : array_create(0, 0),
			construir_num : array_create(0, 0),
			previo : array_create(0, 0),
			energia : 0,
			alcance : 0,
			liquido : -1,
			liquido_num : 0,
			sale_liquidos : array_create(0, 0),
			procesos : array_create(0, null_proceso)
		}
		null_fuente = {
			flag : false,
			a : 0,
			b : 0,
			dir : 0,
			ta : 0,
			tb : 0,
			dis : 0,
			conectado : false,
			rss : 0,
			sale : 0,
			index : -1,
			orig : undefined
		}
		null_camino = {
			a : 0,
			b : 0,
			done : false,
			rss : 0
		}
		null_ruta = {
			a : 0,
			b : 0,
			done : false,
			bfs : -1
		}
		null_toma = {
			a : 0,
			b : 0,
			oa : -1,
			ob : -1,
			ca : 0,
			cb : 0,
			pieza : array_create(0, 0)
		}
		null_campo = {
			dis : -1,
			lab : -1,
			equipo : 0,
			agua : false,
			a : 0,
			b : 0,
			usos : 0
		}
		null_obra = ia_crear_obra(array_create(0, null_plantilla), array_create(0, null_fuente), -1)
		null_personalidad = {
			indice : 0,
			nombre : "Economista",
			basicos : 1,
			avance : 0,
			curiosidad : 0,
			investigar : 1,
			defensa : 1,
			ejercito : 1,
			meta : 1,
			alcance : 1,
			torres : 1,
			salud : 0,
			material : 1,
			grupo : 6,
			precio_torres : 1,
			precio_drones : 1,
			precio_tecnologia : 1,
			precio_taladro : 1,
			cobre : 0,
			hierro : 0
		}
		null_dificultad = {
			indice : 0,
			construir : 0,
			planificar : 0,
			segunda : false,
			ventaja : false,
			tiempo : 0
		}
		null_receta = {
			rss : 0,
			etapa : 0,
			meta : 0,
			peso : 0,
			credito : 0,
			ore : -1,
			zonas : 0,
			posible : true,
			edificios : array_create(0, 0),
			fabrica : -1,
			plantillas : array_create(0, null_plantilla),
			saladas : array_create(0, null_plantilla),
			opcional : false,
			modo : -1,
			entradas : array_create(0, array_create(0, 0)),
			primero : 0,
			desviar : false,
			liquido : -1,
			extras : array_create(0, 0),
			espera : -1,
			previo_id : array_create(0, 0),
			previo_num : array_create(0, 0)
		}
		null_meta = {
			orden : array_create(2, -1),
			reserva : array_create(0, 0)
		}
	#endregion
	IA = false
	ia_spawn_preparado = false
	ia_grid_real = ds_grid_create(xsize, ysize)
	#macro IA_SUELO_CALLE 1
	#macro IA_SUELO_HIELO 2
	#macro IA_SUELO_RESERVA 4
	#macro IA_SUELO_ZONA 8
	#macro IA_SUELO_AISLADO 8192
	#macro IA_SUELO_LIQUIDO 16384
	#macro IA_SUELO_PARED 32768
	#macro IA_SUELO_OCUPADO 65536
	#macro IA_SUELO_OBRA 114703
	#macro IA_SUELO_TODO 131071
	ia_suelo = ds_grid_create(xsize, ysize)
	ia_bloqueo = ds_grid_create(xsize, ysize)
	ia_visitas = ds_grid_create(xsize, ysize)
	ia_visita_marca = 0
	#macro IA_VETA_RADIO 6
	ia_vetas = array_create(0, array_create(0, array_create(3, 0)))
	ia_veta_agua = array_create(0, false)
	ia_orillas = array_create(0, array_create(0, array_create(3, 0)))
	ia_chunks_zona = array_create(0, array_create(5, 0))
	ia_grid_camino = ds_grid_create(xsize, ysize)
	ia_build_queue = array_create(0, array_create(0, 0))
	ia_build_pos = 0
	ia_build_rss = 0
	#macro ia_queue_producir 0
	#macro ia_queue_defender 1
	#macro ia_queue_investigar 2
	#macro ia_queue_mejorar 3
	#macro IA_ESTRATEGIA_ESPERA 600
	#macro IA_ORDENES_MAX 4
	#macro IA_ORDEN_PACIENCIA 3600
	#macro IA_FALLO_ESPERA 1200
	#macro IA_FALLOS_RENDIRSE 4
	#macro IA_META_FALLOS 2
	#macro IA_META_FALTA 3
	#macro IA_PUNTOS_MIN 0.1
	#macro IA_DEMANDA_PESO 0.4
	#macro IA_RITMO_PESO 0.15
	#macro IA_NIVEL_MAX 4
	#macro IA_SALUD_META 0.6
	#macro IA_RESERVA_MINUTOS 3
	#macro IA_NIVEL_META 0.5
	#macro IA_ATAQUE_MEMORIA 3600
	#region Personalidades
		#macro IA_DEFECTO 0
		#macro IA_EXPANSIONISTA 1
		#macro IA_DEFENSIVA 2
		#macro IA_TECNOCRATA 3
		#macro IA_AGRESIVA 4
		#macro IA_PERSONALIDADES 5
		ia_personalidades = array_create(IA_PERSONALIDADES, null_personalidad)
		for(a = 0; a < IA_PERSONALIDADES; a++){
			ia_personalidades[a] = variable_clone(null_personalidad)
			ia_personalidades[a].indice = a
		}
		ia_personalidades[IA_DEFECTO].cobre = 50
		ia_personalidades[IA_DEFECTO].hierro = 50
		ia_personalidades[IA_EXPANSIONISTA].nombre = "Expansionista"
		ia_personalidades[IA_EXPANSIONISTA].basicos = 1.5
		ia_personalidades[IA_EXPANSIONISTA].meta = 1.5
		ia_personalidades[IA_EXPANSIONISTA].alcance = 2
		ia_personalidades[IA_EXPANSIONISTA].precio_taladro = 0.8
		ia_personalidades[IA_DEFENSIVA].nombre = "Defensiva"
		ia_personalidades[IA_DEFENSIVA].defensa = 2
		ia_personalidades[IA_DEFENSIVA].torres = 2
		ia_personalidades[IA_DEFENSIVA].precio_torres = 0.8
		ia_personalidades[IA_TECNOCRATA].nombre = "Tecnócrata"
		ia_personalidades[IA_TECNOCRATA].investigar = 2
		ia_personalidades[IA_TECNOCRATA].avance = 0.3
		ia_personalidades[IA_TECNOCRATA].curiosidad = 0.3
		ia_personalidades[IA_TECNOCRATA].salud = 0.6
		ia_personalidades[IA_TECNOCRATA].precio_tecnologia = 0.8
		ia_personalidades[IA_AGRESIVA].nombre = "Agresiva"
		ia_personalidades[IA_AGRESIVA].ejercito = 2
		ia_personalidades[IA_AGRESIVA].material = 1.5
		ia_personalidades[IA_AGRESIVA].grupo = 4
		ia_personalidades[IA_AGRESIVA].precio_drones = 0.8
		ia_personalidad = ia_personalidades[IA_DEFECTO]
	#endregion
	#region Dificultades
		#macro IA_FACIL 0
		#macro IA_MEDIO 1
		#macro IA_DIFICIL 2
		ia_dificultades = [
			{indice : IA_FACIL, construir : 60, planificar : 150, segunda : false, ventaja : false, tiempo : 0},
			{indice : IA_MEDIO, construir : 30, planificar : 60, segunda : true, ventaja : true, tiempo : 3000},
			{indice : IA_DIFICIL, construir : 20, planificar : 20, segunda : false, ventaja : true, tiempo : 2400}
		]
		ia_dificultad = ia_dificultades[IA_MEDIO]
		#macro IA_SEGUNDA_LIBRE 0
		#macro IA_SEGUNDA_LISTA 1
		#macro IA_SEGUNDA_USADA 2
		ia_segunda = IA_SEGUNDA_LIBRE
	#endregion
	ia_queue = array_create(0, array_create(2, 0))
	ia_orden_activa = false
	ia_orden_tiempo = 0
	ia_nivel = 0
	ia_ritmo = array_create(0, 0)
	ia_ingreso = array_create(0, 0)
	ia_stock = array_create(0, 0)
	ia_orden_espera = array_create(400, 0)
	ia_orden_fallos = array_create(400, 0)
	ia_ataque_visto = 0
	#macro IA_DEFENSA_MINIMA 1
	#macro IA_PUNTOS_DEFENSA 0.7
	#macro IA_PUNTOS_ATAQUE 0.5
	#macro IA_DEFENSA_AZAR 0.5
	ia_ataques = 0
	ia_chunk_construidos = ds_grid_create(chunk_xsize, chunk_ysize)
	ia_chunk_construidos_array = array_create(0, [0])
	ia_chunk_defensa = ds_grid_create(chunk_xsize, chunk_ysize)
	ia_tiles_nucleo = array_create(0, 0)
	ia_reservado = ds_grid_create(xsize, ysize)
	ia_calle = ds_grid_create(xsize, ysize)
	ia_chunk_rss = ds_grid_create(chunk_xsize, chunk_ysize)
	ia_chunk_tipo = ds_grid_create(chunk_xsize, chunk_ysize)
	ia_zonas = 0
	ia_tiles_copia = ds_grid_create(xsize, ysize)
	ia_tiles_prueba = ds_grid_create(xsize, ysize)
	ia_tiles_toma = ds_grid_create(xsize, ysize)
	ia_tiles_central = ds_grid_create(xsize, ysize)
	ia_tiles_alta = ds_grid_create(xsize, ysize)
	ia_ruta_cola = ds_priority_create()
	ia_ruta_distancia = ds_grid_create(xsize, ysize)
	ia_ruta_cerrado = ds_grid_create(xsize, ysize)
	#macro IA_FASE_BUSCAR 0
	#macro IA_FASE_PROBAR 1
	#macro IA_FASE_ENERGIA 2
	#macro IA_FASE_PEGAR 3
	#macro IA_PLAN_CINTAS 100
	ia_plan = undefined
	ia_tiles_plan = ds_grid_create(xsize, ysize)
	#macro IA_AGUA_MAX 60
	#macro IA_AGUA_PESO 1
	#macro IA_AGUA_VENTAJA 30
	#macro IA_TUBERIA_BUSQUEDA 1500
	#macro IA_TUBERIA_SALTO 6
	#macro IA_EVAPORADORES 5
	#macro IA_EVAPORADORES_INTENTOS 8
	#macro IA_GRUPO_EXTRACCION 1
	#macro IA_GRUPO_INDUSTRIA 2
	#macro IA_GRUPO_DEFENSA 5
	#macro IA_PESO_ETAPA 0.2
	#macro IA_PESO_MIN 0.35
	#macro IA_ENERGIA_CENTRAL 120
	#macro IA_MEJORAR_CINTAS 0
	#macro IA_MEJORAR_ENERGIA 1
	#macro IA_MEJORAR_ACIDO 3
	#macro IA_MEJORAR_BATERIAS 4
	#macro IA_MEJORAR_MEZCLA 5
	#macro IA_MEZCLA_INCENDIARIO 75
	#macro IA_MEZCLA_AZUFRE 25
	#macro IA_ACIDO_INTENTOS 1
	#macro IA_PUNTOS_BATERIAS 0.3
	#macro IA_BATERIAS_SEGUNDOS 30
	#macro IA_BATERIAS_MAX 6
	#macro IA_URANIO_CELDAS 4
	#macro IA_URANIO_RENDIMIENTO 15
	#macro IA_URANIO_PESO 4
	#macro IA_URANIO_SITIOS 40
	#macro IA_SITIO_SEPARACION 5
	#macro IA_SITIO_LLENO 0.9
	#macro IA_SITIO_HUECO 4
	#macro IA_SITIOS_CHUNKS 60
	#macro IA_URANIO_CINTAS 2
	#macro IA_URANIO_DISTANCIA 20
	#macro IA_URANIO_ALCANCE 100
	#macro IA_PETROLEO_DISTANCIA 60
	#macro IA_PETROLEO_ALCANCE 100
	#macro IA_TOMA_SALTO 15
	#macro IA_PUNTOS_EJERCITO 0.5
	#macro IA_PUNTOS_AEREO 0.3
	#macro IA_PUNTOS_MULAS 0.8
	#macro IA_MULA_RUTAS 3
	#macro IA_RUTAS_NUCLEO 0.5
	#macro IA_PUNTOS_ESTRATEGICAS 0.65
	#macro IA_BONO_ESTRATEGICA 2
	#macro IA_MULAS_BRONCE 90
	#macro IA_OLEADA_MULA 4
	#macro IA_OLEADA_MULA_PESO 2
	#macro IA_RUTA_LEJOS 500
	#macro IA_PUERTO_DESVIO 500
	#macro IA_PUERTO_PESO 1.5
	#macro IA_RUTA_BONO 0.5
	#macro IA_RUTA_FALTA 2
	#macro IA_MULA_CARGA 5
	#macro IA_MULA_CAUDAL (1 / 100)
	#macro IA_MULA_CAUDAL_ALMACEN (1 / 60)
	#macro IA_MULA_OCUPACION 0.5
	#macro IA_MEJORAR_RUTAS 8
	#macro IA_PUNTOS_RUTAS 0.6
	#macro IA_MEJORAR_REFINAR 60
	#macro IA_MEJORAR_ENRIQUECER 61
	#macro IA_MEJORAR_SILO 62
	#macro IA_MEJORAR_DRON 70
	#macro IA_BARCO_ALCANCE 40
	#macro IA_BARCO_COSTA 15
	#macro IA_NUCLEAR_MARGEN 25
	#macro IA_NUCLEAR_PESO 3
	#macro IA_NUCLEAR_BOMBAS 2
	#macro IA_SILO_CONSUMO 0.3
	#macro IA_SILO_ALCANCE 3
	#macro IA_SILO_DISTANCIA 80
	#macro IA_SILO_ESPERA 9000
	#macro IA_PUNTOS_SILO 1
	#macro IA_NUCLEAR_INTENTOS 3
	#macro IA_NUCLEAR_TURNO 4800
	#macro IA_NUCLEAR_MEZCLA 90
	#macro IA_URANIO_TALADROS 3
	#macro MISIL_NUCLEAR 2
	#macro IA_RUTA_SOBRA 5
	#macro IA_RUTA_LISTA 3
	#macro MULA_CARGA_MIN 5
	#macro MULA_PACIENCIA 600
	#macro IA_MULA_CELDAS 6
	#macro IA_ENSAMBLADORAS_MAX 3
	#macro IA_ALMACEN_RADIO 6
	#macro IA_POTENCIAR 10
	#macro IA_PUNTOS_POTENCIAR 0.3
	#macro IA_PUNTOS_DESALADORA 0.3
	#macro IA_PUNTOS_LASER 0.4
	#macro IA_PUNTOS_ALTA_TENSION 0.25
	#macro IA_LASER_CONSUMO 0.5
	#macro IA_EJERCITO_RITMO 0.3
	#macro IA_EJERCITO_MUESTRAS 16
	#macro IA_EJERCITO_SEPARACION 10
	#macro IA_TOMA_DISTANCIA 30
	#macro IA_TOMA_INTENTOS 3
	#macro IA_TOMA_FALLOS 2
	#macro IA_TOMA_SITIOS 6
	#macro IA_TOMA_MENA 300
	#macro IA_TOMA_SITIO 4000
	#macro IA_CONTORNO_ENTERO 2
	#macro IA_TOMA_CELDAS 1000
	#macro IA_ATAQUE_PAUSA 600
	#macro IA_CENTRAL_RESERVA 5
	#macro IA_PUNTOS_ENERGIA 0.7
	#macro IA_RED_MINIMA 0.7
	#macro IA_REFUERZO_MAX 6
	ia_sin_energia = undefined
	#macro IA_CENTRAL_ALCANCE 1200
	#macro IA_ALTA_NO 0
	#macro IA_ALTA_SI 1
	#macro IA_ALTA_SOLO 2
	#macro IA_ALTA_CABLES 10
	#macro IA_ALTA_CERCA 400
	#macro IA_ALTA_MARGEN 100
	#macro IA_ALTA_RADIO 4
	#macro IA_DEPOSITO 1000
	#macro IA_TORRE_DISTANCIA 30
	#macro IA_TORRE_INTENTOS 3
	#macro IA_LASER_INTENTOS 2
	ia_rutas_mula = array_create(0, array_create(7, 0))
	ia_sin_toma = array_create(0, -1)
	ia_mulas_posibles = false
	ia_chunk_municion = ds_grid_create(chunk_xsize, chunk_ysize)
	ia_grid_municion = ds_grid_create(chunk_xsize, chunk_ysize)
	ia_centrales = array_create(0, null_central)
	ia_hay_deposito = false
	ia_desalar = false
	ia_hielo = false
	ia_grid_petroleo = ds_grid_create(xsize, ysize)
	ia_grid_agua = ds_grid_create(xsize, ysize)
	ia_grid_dulce = ds_grid_create(xsize, ysize)
	ia_grid_salada = ds_grid_create(xsize, ysize)
	ia_grid_acido = ds_grid_create(xsize, ysize)
	#macro IA_REINTENTOS 3
	ia_reintentos = 0
	ia_chunk_extrae = ds_grid_create(chunk_xsize, chunk_ysize)
	ia_chunk_vecinos = ds_grid_create(chunk_xsize, chunk_ysize)
	ia_puntos_industria = ds_grid_create(chunk_xsize, chunk_ysize)
	ia_puntos_extraccion = ds_grid_create(chunk_xsize, chunk_ysize)
	#macro IA_EXTRACCION_BONO 6
	#macro IA_CALLE_CARGA 3
	#macro IA_CALLE_DESVIO 2
	#macro IA_ZONA_COBRE 1
	#macro IA_ZONA_CARBON 2
	#macro IA_ZONA_HIERRO 4
	#macro IA_ZONA_BAUXITA 16
	#macro IA_ZONA_ARENA 256
	#macro IA_ZONA_PETROLEO 32
	#macro IA_ZONA_SAL 64
	ia_despeje_a = -1
	ia_despeje_b = -1
	ia_pozo_a = -1
	ia_pozo_b = -1
	#macro IA_RESERVA_ANCHO 3
	#macro IA_CRUCE_MAX 3
	#macro IA_TALADRO_PESO 0.05
	#macro IA_TALADRO_RESERVA 300
	#macro IA_PUENTE_ALCANCE 10
	#macro IA_PUENTE_COSTE 10
	#macro IA_PUENTE_DISTANCIA 10000
	#macro IA_PUENTE_HIERRO 8
	#macro IA_PUENTE_EDIFICIOS 2
	ia_atob_puentes = 0
	ia_puente_espera = false
	ia_pasos = ds_grid_create(xsize, ysize)
	ia_isla = ds_grid_create(xsize, ysize)
	ia_pasos_celdas = array_create(0, 0)
	ia_isla_pasos = array_create(0, array_create(0, null_paso))
	#macro IA_FALLO_RADIO 4
	ia_fallos = array_create(0, 0)
	#macro IA_FALLO_HORNO_RADIO 3
	#macro IA_OLVIDO_RADIO 15
	ia_fallos_horno = array_create(0, 0)
	ia_plan_fuentes = [array_create(0, 0), array_create(0, 0)]
	ia_plan_culpa = -1
	ia_fallos_version = -1
	ia_isla_cerrada = 0
	#macro IA_EJE_PENDIENTE -2
	ia_eje_cruce = ds_grid_create(xsize, ysize)
	ia_eje_plan = ds_grid_create(xsize, ysize)
	#macro IA_USADO_EMISOR 2
	#macro IA_USADO_PENDIENTE -1
	#macro IA_HORNO_DISTANCIA 30
	#macro IA_PEGADO 5000
	#macro IA_PEGADO_TALADROS 2
	#macro IA_PEGADO_SITIOS 5
	#macro IA_PEGADO_SEPARACION 3
	#macro IA_PEGADO_PASO 10
	ia_pegado_fallo = -1
	#macro IA_REABASTECER_DISTANCIA 40
	#macro IA_REABASTECER_INTENTOS 3
	#macro IA_RESERVA_COBRE 45
	#macro IA_RESERVA_ALUMINIO 50
	#macro IA_PESO_REABASTECER 1.5
	#macro IA_FABRICA 2000
	#macro IA_POTENCIA 3000
	#macro IA_HORNO_BUSQUEDA 150
	#macro IA_PLANTILLA_INTENTOS 3
	#macro IA_PLANTILLA_SEPARACION 6
	#macro IA_PROCESO_PENALIZACION 12
	#macro IA_CHUNK_INDUSTRIA 1000
	#macro IA_INDUSTRIA_CHUNKS 3
	#macro IA_INDUSTRIA_DESVIO 25
	#macro IA_INDUSTRIA_BONO 8
	#macro IA_INDUSTRIA_LEJOS 0.5
	#macro IA_INDUSTRIA_NUCLEO 20
	#macro IA_INDUSTRIA_VECINO 5
	#macro IA_INDUSTRIA_LIBRE 12
	#macro IA_INDUSTRIA_RECURSO 40
	#macro IA_INDUSTRIA_CALLE 8
	#macro IA_INDUSTRIA_CALLE_DENTRO 0.5
	#macro IA_EXTRAE_NUCLEO 3
	#macro IA_EXTRAE_VECINO 1.5
	#macro IA_EXTRAE_CALLE 2
	#macro IA_EXTRAE_CALLE_DENTRO 0.1
	#macro IA_CAUDAL_MARGEN 1.1
	#macro IA_TRONCO_BRONCE 100
	#macro IA_CAUDAL_GANANCIA 0.3
	#macro IA_PUNTOS_CINTAS 0.7
	#macro IA_ENRUTADORES_MAX 4
	#macro IA_TEMPORIZADOR 3600
	ia_temporizador = 0
	ia_espera = 0
	ia_red_version = 0
	ia_version_cruzables = -1
	ia_version_destinos = -1
	ia_red_salidas = array_create(0, 0)
	ia_mejorar_camino = array_create(0, 0)
	#macro IA_LINEA_FIJA -1
	#macro IA_LINEA_MUERTA -2
	ia_mezclable = ds_grid_create(xsize, ysize)
	ia_grid_sitio = ds_grid_create(xsize, ysize)
	ds_grid_clear(ia_grid_sitio, 0)
	ia_conversiones = {}
	ia_atob_fin_a = -1
	ia_atob_fin_b = -1
	#macro IA_ESPACIO_MIN 200
	#macro IA_ESPACIO_DIVISOR 50
	#macro IA_MENAS_MIN 12
	#macro IA_MENAS_DISTANCIA 25
	#macro IA_MENAS_DIS_MIN 5
	#macro IA_MENAS_DIS_MAX 15
	#macro IA_BFS_MAX 2000
	#macro IA_BFS_PASO 100
	#macro IA_BFS_CERCA 40
	#macro IA_BFS_LEJOS 200
	#macro IA_BFS_TOPE 10000
	#macro IA_BFS_PESO 2
	#macro IA_BOLSA_MAX 60
	#macro IA_DESEMPATE 1000000
	#macro IA_CABLE_BUSQUEDA 1500
	#macro IA_CABLE_PESO 1.5
	#macro IA_CABLE_TRAMO 100000
	#macro IA_CABLE_PLANEADO -2
	#macro IA_CABLE_VISTO -3
	ia_cable_saltos = [array_create(0, 0), array_create(0, 0)]
	ia_cable_largo = 0
	#macro IA_REFERENCIA_MARGEN 2
	#macro IA_ATAQUE_ESPERA 900
	#macro IA_COSTE_MEZCLA 3
	#macro IA_COSTE_SATURADA 3
	ia_ultimo_ataque = -IA_ATAQUE_ESPERA
	ia_reparar_pos = 0
	#macro IA_YACIMIENTO 1000
	#macro IA_YACIMIENTO_CELDAS 12
	#macro IA_YACIMIENTO_TALADROS 3
	#macro IA_YACIMIENTO_LINEAS 2
	#macro IA_YACIMIENTO_INTENTOS 4
	#macro IA_CONTORNO_TRAMO 12
	#macro IA_CONTORNO_HUECO 8
	#macro IA_CONTORNO_PASOS 4000
	#macro IA_CONTORNO_VUELTAS 6
	#macro IA_CONTORNO_PARTE 0.6
	#macro IA_TRONCO_RODEO 1.5
	#macro IA_TRONCO_MARGEN 10
	#macro IA_BORDE_CERRADO -1
	#macro IA_BORDE_LIBRE 1
	#macro IA_BORDE_VISTO 2
	#macro IA_BORDE_TALADRO 3
	#macro IA_LINEA_TALADROS 6
	#macro IA_LINEA_CINTAS 2
	#macro IA_LINEA_INTENTOS 3
	#macro IA_CINTA_TALADROS 7
	ia_linea_tope = IA_CINTA_TALADROS
	#macro IA_TALADRO_RESTO 30
	#macro IA_TALADRO_MINIMO 20
	#macro IA_TALADRO_RENDIMIENTO 0.95
	#macro IA_META_HOLGURA 0.25
	#macro IA_META_COBRE 40
	#macro IA_DEMANDA_MARGEN 0.3
	#macro IA_SUMINISTRO_RADIO 12
	#macro IA_SUMINISTRO_TRAMO 12
	#macro IA_SUMINISTRO_ESPERA 1200
	#macro IA_SUMINISTRO_INTENTOS 4
	#macro IA_SUMINISTRO_RELEVOS 3
	ia_yacimientos = array_create(0, null_yacimiento)
	ia_lineas = array_create(0, null_linea)
	ia_linea_activa = undefined
	ia_linea_carga = array_create(0, 0)
	ia_linea_extra = array_create(0, 0)
	ia_version_lineas = -1
	ia_contactos_celda = [array_create(0, 0), array_create(0, 0)]
	ia_grid_yacimiento = ds_grid_create(xsize, ysize)
	ia_grid_borde = ds_grid_create(xsize, ysize)
	ia_grid_contorno = ds_grid_create(xsize, ysize)
	ia_grid_tomas = ds_grid_create(xsize, ysize)
	ia_grid_linea = ds_grid_create(xsize, ysize)
#endregion
null_sound = sound_play(snd_explosion, 0, 0, 0)
#region Icosaedro
	icosaedro_rotx = 0
	icosaedro_roty = 0
	phi = (1 + sqrt(5)) / 2
	ico = [
		[-1, phi, 0],
		[1, phi, 0],
		[-1, -phi, 0],
		[1, -phi, 0],
		[0, -1, phi],
		[0, 1, phi],
		[0, -1, -phi],
		[0, 1, -phi],
		[phi, 0, -1],
		[phi, 0, 1],
		[-phi, 0, -1],
		[-phi, 0, 1]]
	giro_cos = dcos(darctan(1 / phi))
	giro_sin = dsin(darctan(1 / phi))
	for(a = 0; a < 12; a++){
		giro_x = ico[a, 0]
		ico[a][0] = giro_x * giro_cos + ico[a, 1] * giro_sin
		ico[a][1] = ico[a, 1] * giro_cos - giro_x * giro_sin
	}
	punto = array_create(12)
	for(a = 0; a < 12; a++)
		punto[a] = array_create(12, -1)
	icosaedro_vertice = array_create(0, array_create(3, 0))
	for(a = 0; a < 12; a++){
		a1 = ico[a, 0]
		a2 = ico[a, 1]
		a3 = ico[a, 2]
		for(b = a + 1; b < 12; b++){
			b1 = ico[b, 0]
			b2 = ico[b, 1]
			b3 = ico[b, 2]
			if point_distance_3d(a1, a2, a3, b1, b2, b3) > sqrt(5)
				continue
			punto[a][b] = array_length(icosaedro_vertice)
			array_push(icosaedro_vertice, [(2 * a1 + b1) / 3, (2 * a2 + b2) / 3, (2 * a3 + b3) / 3])
			punto[b][a] = array_length(icosaedro_vertice)
			array_push(icosaedro_vertice, [(a1 + 2 * b1) / 3, (a2 + 2 * b2) / 3, (a3 + 2 * b3) / 3])
		}
	}
	icosaedro_cara = array_create(0, array_create(0, 0))
	for(a = 0; a < 12; a++){
		vecinos = array_create(0, 0)
		for(b = 0; b < 12; b++)
			if punto[a][b] != -1
				array_push(vecinos, b)
		actual = vecinos[0]
		cara = [punto[a][actual]]
		array_delete(vecinos, 0, 1)
		while array_length(vecinos) > 0{
			b = 0
			while punto[actual][vecinos[b]] = -1
				b++
			actual = vecinos[b]
			array_push(cara, punto[a][actual])
			array_delete(vecinos, b, 1)
		}
		array_push(icosaedro_cara, cara)
	}
	for(a = 0; a < 12; a++)
		for(b = a + 1; b < 12; b++)
			if punto[a][b] != -1
				for(c = b + 1; c < 12; c++)
					if punto[b][c] != -1 and punto[a][c] != -1
						array_push(icosaedro_cara, [punto[a][b], punto[b][a], punto[b][c], punto[c][b], punto[c][a], punto[a][c]])
	radio = point_distance_3d(0, 0, 0, icosaedro_vertice[0, 0], icosaedro_vertice[0, 1], icosaedro_vertice[0, 2])
	len = array_length(icosaedro_cara)
	for(a = array_length(icosaedro_vertice) - 1; a >= 0; a--)
		for(b = 0; b < 3; b++)
			icosaedro_vertice[a][b] /= radio
	icosaedro_normal = array_create(0, array_create(3, 0))
	for(a = 0; a < len; a++){
		cara = icosaedro_cara[a]
		nx = 0
		ny = 0
		nz = 0
		for(b = array_length(cara) - 1; b >= 0; b--){
			nx += icosaedro_vertice[cara[b], 0]
			ny += icosaedro_vertice[cara[b], 1]
			nz += icosaedro_vertice[cara[b], 2]
		}
		largo = point_distance_3d(0, 0, 0, nx, ny, nz)
		array_push(icosaedro_normal, [nx / largo, ny / largo, nz / largo])
		v0 = icosaedro_vertice[cara[0]]
		v1 = icosaedro_vertice[cara[1]]
		v2 = icosaedro_vertice[cara[2]]
		if v0[0] * (v1[1] * v2[2] - v1[2] * v2[1]) + v0[1] * (v1[2] * v2[0] - v1[0] * v2[2]) + v0[2] * (v1[0] * v2[1] - v1[1] * v2[0]) < 0
			icosaedro_cara[a] = array_reverse(cara)
	}
	icosaedro_vecino = array_create(len)
	for(a = 0; a < len; a++)
		icosaedro_vecino[a] = array_create(0, 0)
	for(a = 0; a < len; a++)
		for(b = a + 1; b < len; b++){
			comunes = 0
			for(c = array_length(icosaedro_cara[a]) - 1; c >= 0; c--)
				if array_contains(icosaedro_cara[b], icosaedro_cara[a][c])
					comunes++
			if comunes = 2{
				array_push(icosaedro_vecino[a], b)
				array_push(icosaedro_vecino[b], a)
			}
		}
	icosaedro_pantalla_x = array_create(array_length(icosaedro_vertice), 0)
	icosaedro_pantalla_y = array_create(array_length(icosaedro_vertice), 0)
	icosaedro_color = array_create(len, make_color_rgb(70, 130, 90))
	for(a = 0; a < 12; a++)
		icosaedro_color[a] = make_color_rgb(150, 120, 70)
	icosaedro_arrastre = false
	icosaedro_arrastre_dist = 0
	icosaedro_mouse_x = 0
	icosaedro_mouse_y = 0
	icosaedro_objetivo = -1
	icosaedro_hover = -1
	icosaedro_textura = array_create(len, -1)
	icosaedro_atlas = -1
	icosaedro_atlas_sprites = array_create(0, spr_hexagono)
	icosaedro_z = array_create(len, 0)
	icosaedro_cx = array_create(len, 0)
	icosaedro_cy = array_create(len, 0)
	icosaedro_uv_x = array_create(len)
	icosaedro_uv_y = array_create(len)
	for(a = 0; a < len; a++){
		b = array_length(icosaedro_cara[a])
		icosaedro_uv_x[a] = array_create(b, 0)
		icosaedro_uv_y[a] = array_create(b, 0)
		for(c = 0; c < b; c++){
			icosaedro_uv_x[a][c] = b = 6 ? dcos(60 * c) : dsin(60) * dcos(90 + 72 * c)
			icosaedro_uv_y[a][c] = b = 6 ? -dsin(60 * c) / dsin(60) : -dsin(90 + 72 * c)
		}
	}
#endregion
null_edificio = undefined
null_dron = undefined
null_red = undefined
null_flujo = undefined
null_edificio = add_edificio(-1, 0, 0, 0, -1, true)
#region PUNTEROS
	#macro ptre_jugador 0
	#macro ptre_chunk 1
	#macro ptre_total 2
	#macro ptre_index 3
	#macro ptre_luz 4
	#macro ptre_activo 5
	#macro ptre_red 6
	#macro ptre_flujo_1 7
	#macro ptre_flujo_2 8
	#macro ptre_torre_dron 9
	#macro ptre_torre_edificio 10
	#macro ptre_salida_drones 11
	#macro ptre_jugador_index 12
	#macro ptre_fuego 13
	#macro ptre_chunk_jugador 14
	#macro ptre_cargando 15
	#macro ptre_MAX 16
#endregion
orden_punteros = [ptre_index, ptre_activo, ptre_jugador, ptre_jugador_index, ptre_chunk, ptre_chunk_jugador, ptre_cargando]
escala_exacta = power(2, 1000)
null_edificio.link = null_edificio
tip_edificio = null_edificio
null_edificio.energia_link = array_create(0, null_edificio)
null_edificio.flujo_link = array_create(0, null_edificio)
null_edificio.flujo_2_link = array_create(0, null_edificio)
null_edificio.edificios_cercanos = array_create(0, null_edificio)
null_edificio.edificios_cercanos_heridos = array_create(0, null_edificio)
null_edificio.reparadores_cercanos = array_create(0, null_edificio)
null_edificio.target_edificio = null_edificio
null_edificio.torres = array_create(0, null_edificio)
build_target = null_edificio
procesador_select = null_edificio
null_edificio.procesador_link = array_create(0, null_edificio)
edificios_pendientes = array_create(0, null_edificio)
edificios_totales = array_create(0, null_edificio)
nucleos = array_create(EQUIPOS, null_edificio)
edificios_fuego = array_create(0, null_edificio)
build_array_edificios = array_create(0, null_edificio)
build_array_edificios_input = array_create(0, null_edificio)
build_array_edificios_output = array_create(0, null_edificio)
demoler_marcados = array_create(0, null_edificio)
show_menu_build = null_edificio
luces = array_create(0, {a : 0, b : 0, x : 0, y : 0, r : 0, source : null_edificio})
//Puertos de Carga
puerto_carga_link = null_edificio
puerto_carga_rss = 0
puerto_carga_select = 0
//Enemigos
efectos_nombre = ["Shock", "Fuego"]
efectos_max = array_length(efectos_nombre)
null_dron = add_dron(0, 0, 0, 0, true)
#region PUNTEROS
	#macro ptrd_jugador 0
	#macro ptrd_chunk 1
	#macro ptrd_total 2
	#macro ptrd_jugador_index 3
	#macro ptrd_chunk_jugador 4
	#macro ptrd_aereo 5
	#macro ptrd_celda 6
	#macro ptrd_MAX 7
	#macro FUENTE_SIZE 3
	#macro BORDE_SIZE 4
	#macro ESCAPE_SIZE 3
	#macro ESCAPE_MAX 256
	#macro CAMPO_RADIO_AGUA 14
	#macro CAMPO_VIDA_POR_PASO 50
	#macro ORDEN_DRONES_POR_CELDA 4
	#macro SEPARACION_FRENO_MAX 0.5
	#macro SEPARACION_PERIODO 2
	#macro CAMPO_REPARAR_MAX 0.25
	#macro CAMPO_PASO 1000
#endregion
null_edificio.target = null_dron
null_dron.target_dron = null_dron
selected_drones = array_create(0, null_dron)
drones = array_create(0, null_dron)
drones_jugador = array_create(EQUIPOS, array_create(0, null_dron))
for(a = 0; a < EQUIPOS; a++)
	drones_jugador[a] = array_create(0, null_dron)
drones_propios = drones_jugador[jugador]
drones_aereos = array_create(0, null_dron)
drones_no_aereos = array_create(0, null_dron)
null_beta = {
	recurso : 0,
	terrenos : array_create(0, 0),
	center_x : 0,
	center_y : 0,
	cantidad : 0
}
betas = array_create(0, null_beta)
null_lago = {
	liquido : 0,
	terrenos : array_create(0, 0),
	center_x : 0,
	center_y : 0
}
lagos = array_create(0, null_lago)
null_explosion_mark = {
	x : 0,
	y : 0,
	rot : 0
}
#region GRIDS
	blueprint_grid = ds_grid_create(xsize, ysize)
	edificio_bool = ds_grid_create(xsize, ysize)
	edificio_id = ds_grid_create(xsize, ysize)
	ore = ds_grid_create(xsize, ysize)
	ore_amount = ds_grid_create(xsize, ysize)
	terreno = ds_grid_create(xsize, ysize)
	ore_random = ds_grid_create(xsize, ysize)
	pre_abtoxy = ds_grid_create(xsize + 2, ysize + 2)
	pre_abtox = ds_grid_create(xsize + 2, ysize + 2)
	pre_abtoy = ds_grid_create(xsize + 2, ysize + 2)
	terreno_pared_index = ds_grid_create(xsize, ysize)
	background_bool = ds_grid_create(chunk_xsize, chunk_ysize)
	usable_grid_bool = ds_grid_create(xsize, ysize)
	usable_grid_real = ds_grid_create(xsize, ysize)
	camino_cola = ds_priority_create()
	campo_marca = ds_grid_create(xsize, ysize)
	campo_stamp = 0
	campos = array_create(0, {dis : -1, lab : -1, equipo : 0, agua : false, a : -1, b : -1, usos : 0})
	campo_previo = undefined
	campo_equipo = array_create(EQUIPOS, -1)
	campo_equipo_agua = array_create(EQUIPOS, -1)
	trazo_celdas = array_create(32, 0)
	escape_grillas = [-1, -1]
	beta_grid = ds_grid_create(xsize, ysize)
	pared_sombra = ds_grid_create(xsize, ysize)
	tile_animado_chunk = ds_grid_create(chunk_xsize, chunk_ysize)
	background = ds_grid_create(chunk_xsize, chunk_ysize)
	chunk_dron = ds_grid_create(chunk_xsize, chunk_ysize)
	celda_dron = ds_grid_create(xsize, ysize div 2 + 1)
	chunk_edificios = ds_grid_create(chunk_xsize, chunk_ysize)
	chunk_dron_jugador = array_create(EQUIPOS)
	chunk_edificios_jugador = array_create(EQUIPOS)
	for(c = 0; c < EQUIPOS; c++){
		chunk_edificios_jugador[c] = ds_grid_create(chunk_xsize, chunk_ysize)
		chunk_dron_jugador[c] = ds_grid_create(chunk_xsize, chunk_ysize)
	}
	chunk_edificios_estatico = ds_grid_create(chunk_xsize, chunk_ysize)
	chunk_edificios_dinamico = ds_grid_create(chunk_xsize, chunk_ysize)
	chunk_edificios_draw = ds_grid_create(chunk_xsize, chunk_ysize)
	chunk_edificios_background = ds_grid_create(chunk_xsize, chunk_ysize)
	chunk_edificios_dirty = ds_grid_create(chunk_xsize, chunk_ysize)
	chunk_explosion = ds_grid_create(chunk_xsize, chunk_ysize)
	chunk_last_load = ds_grid_create(chunk_xsize, chunk_ysize)
	set_grid_size(false)
#endregion
//Recursos
#region Arreglos
	recurso_sprite = array_create(0, spr_item_hierro)
	recurso_nombre = array_create(0, "")
	recurso_color = array_create(0, c_black)
	recurso_tier = array_create(0, 0)
#endregion
function def_recurso(name, sprite = spr_item_hierro, color = c_black, tier = 0){
	array_push(recurso_nombre, string(name))
	array_push(recurso_sprite, sprite)
	array_push(recurso_color, color)
	array_push(recurso_tier, tier)
	return array_length(recurso_nombre) - 1
}
#region Definición
	idr_cobre = def_recurso("Cobre", spr_item_cobre, #C06A2C, 0)
	idr_carbon = def_recurso("Carbón", spr_item_carbon, #2B2B2B, 0)
	idr_bronce = def_recurso("Bronce", spr_item_bronce, #8C6A3D, 1)
	idr_hierro = def_recurso("Hierro", spr_item_hierro, #7A4A3A, 0)
	idr_acero = def_recurso("Acero", spr_item_acero, #5F6A72, 1)
	idr_arena = def_recurso("Arena", spr_item_arena, #D2B48C, 2)
	idr_piedra = def_recurso("Piedra", spr_item_piedra, #7A7A74, 2)
	idr_vidrio = def_recurso("Vidrio", spr_item_vidrio, #A0A4A8, 2)
	idr_concreto = def_recurso("Concreto", spr_item_concreto, #9A9A94, 3)
	idr_piedra_cuprica = def_recurso("Piedra Cúprica", spr_item_piedra_cobre, #8A5A32, 2)
	//10
	idr_piedra_ferrica = def_recurso("Piedra Férrica", spr_item_piedra_hierro, #6B4B3A, 2)
	idr_piedra_sulfatada = def_recurso("Piedra Sulfatada", spr_item_piedra_azufre, #8E8A6A, 2)
	idr_compuesto_incendiario = def_recurso("Compuesto Incendiario", spr_item_combustible, #A63D2D, 3)
	idr_explosivo = def_recurso("Explosivo", spr_item_explosivos, #C7A12E, 3)
	idr_bateria = def_recurso("Batería", spr_item_bateria, #5B5F3A, 4)
	idr_plastico = def_recurso("Plástico", spr_item_plastico, #B8C2CC, 3)
	idr_electronicos = def_recurso("Electrónicos", spr_item_chip, #3F6F5A, 3)
	idr_uranio_bruto = def_recurso("Uranio Bruto", spr_item_uranio, #6E8F3A, 4)
	idr_uranio_enriquecido = def_recurso("Uranio Enriquecido", spr_item_uranio_235, #9DBB3C, 4)
	idr_uranio_empobrecido = def_recurso("Uranio Empobrecido", spr_item_uranio_238, #4F5F32, 4)
	//20
	idr_sal = def_recurso("Sal", spr_item_sal, #D8D6CF, 2)
	idr_modulos = def_recurso("Módulos", spr_item_modulo, c_red, 4)
	idr_bauxita = def_recurso("Bauxita", spr_item_bauxita, #EE8E61, 2)
	idr_alumina = def_recurso("Alumina", spr_item_alumina, #ECECEC, 2)
	idr_aluminio = def_recurso("Aluminio", spr_item_aluminio, #DCDEE0, 2)
	idr_arena_cuprica = def_recurso("Arena Cúprica", spr_item_arena_cuprica, #8CC9C4, 2)
	idr_arena_ferrica = def_recurso("Arena Férrica", spr_item_arena_ferrica, #D9A27C, 2)
	idr_azufre = def_recurso("Azufre", spr_item_azufre, #DFC840, 2)
#endregion
rss_max = array_length(recurso_nombre)
recurso_combustion = array_create(rss_max, 0)
recurso_combustion[idr_carbon] = 300
recurso_combustion[idr_compuesto_incendiario] = 900
recurso_descripcion = array_create(rss_max, "")
carga_inicial = array_create(rss_max, 0)
rss_sort = ordenar_nombres(recurso_nombre, rss_max)
usable_rss_bool = array_create(rss_max, false)
jugador_producido = ds_grid_create(EQUIPOS, rss_max)
ds_grid_clear(jugador_producido, 0)
jugador_recursos = array_create(EQUIPOS, array_create(0, 0))
for(a = 0; a < EQUIPOS; a++)
	jugador_recursos[a] = array_create(rss_max, 0)
//Disparos
null_municion = add_municion()
municiones = array_create(0, null_municion)
null_caida = {
	x : 0,
	y : 0,
	vel : 0,
	rumbo : 0,
	dir : 0,
	giro : 0,
	index : 0,
	jugador : 0,
	time : 0
}
caidas = array_create(0, null_caida)
#region Tipos de Disparos
	armas = [
		[{recurso : idr_cobre, cantidad : 0.15, dmg : 6}, {recurso : idr_hierro, cantidad : 0.15, dmg : 10}, {recurso : idr_aluminio, cantidad : 0.15, dmg : 15}],
		[{recurso : idr_bronce, cantidad : 0.5, dmg : 80}, {recurso : idr_acero, cantidad : 0.5, dmg : 90}, {recurso : idr_uranio_bruto, cantidad : 1, dmg : 100}],
		[{recurso : idr_explosivo, cantidad : 1, dmg : 650}, {recurso : idr_uranio_bruto, cantidad : 1, dmg : 500}],
		[{recurso : idr_carbon, cantidad : 0.03, dmg : 2}, {recurso : idr_compuesto_incendiario, cantidad : 0.03, dmg : 5}]]
#endregion
//Terrenos
#region Arreglos
	terreno_nombre = array_create(0, "")
	terreno_sprite = array_create(0, spr_hexagono)
	terreno_recurso_bool = array_create(0, false)
	terreno_recurso_id = array_create(0, 0)
	terreno_caminable = array_create(0, false)
	terreno_liquido = array_create(0, false)
	terreno_pared = array_create(0, false)
	terreno_color = array_create(0, c_black)
#endregion
function def_terreno(nombre, sprite = spr_piedra, color = c_black, recurso = -1, caminable = true, liquido = false, pared = false){
	array_push(terreno_nombre, string(nombre))
	array_push(terreno_sprite, sprite)
	array_push(terreno_color, color)
	array_push(terreno_recurso_id, recurso)
	array_push(terreno_recurso_bool, (recurso >= 0))
	array_push(terreno_caminable, caminable)
	array_push(terreno_liquido, liquido)
	array_push(terreno_pared, pared)
	return array_length(terreno_nombre) - 1
}
#region Definición
	idt_piedra = def_terreno("Piedra", spr_piedra, #808080, idr_piedra)
	idt_pasto = def_terreno("Pasto", spr_pasto, #ACD473)
	idt_agua = def_terreno("Agua", spr_agua, #5FC8F0,, false, true)
	idt_arena = def_terreno("Arena", spr_arena, #F7DFB1, idr_arena)
	idt_agua_profunda = def_terreno("Agua Profunda", spr_agua_profunda, #238BB2,, false, true)
	idt_petroleo = def_terreno("Petróleo", spr_petroleo, #000707,, false, true)
	idt_piedra_cuprica = def_terreno("Piedra Cúprica", spr_piedra_cobre, #667F66, idr_piedra_cuprica)
	idt_piedra_ferrica = def_terreno("Piedra Férrica", spr_piedra_hierro, #806666, idr_piedra_ferrica)
	idt_basalto_sulfatado = def_terreno("Basalto Sulfatado", spr_basalto_azufre, #555541, idr_piedra_sulfatada)
	idt_pared_de_piedra = def_terreno("Pared de Piedra", spr_pared_piedra, #707070,, false,, true)
	//10
	idt_pared_de_pasto = def_terreno("Pared de Pasto", spr_pared_pasto, #ABA000,, false,, true)
	idt_pared_de_arena = def_terreno("Pared de Arena", spr_pared_arena, #F7DFB1,, false,, true)
	idt_nieve = def_terreno("Nieve", spr_nieve, #E5FFFF)
	idt_pared_de_nieve = def_terreno("Pared de Nieve", spr_pared_nieve, #CEE5E5,, false,, true)
	idt_lava = def_terreno("Lava", spr_lava, #FBAF5D,, false, true)
	idt_hielo = def_terreno("Hielo", spr_hielo, #9DD2D5)
	idt_basalto = def_terreno("Basalto", spr_basalto, #555555)
	idt_ceniza = def_terreno("Ceniza", spr_ceniza, #191919,,,, true)
	idt_agua_salada = def_terreno("Agua Salada", spr_agua_salada, #3F6E85,, false, true)
	idt_agua_salada_profunda = def_terreno("Agua Salada Profunda", spr_agua_salada_profunda, #274B5C,, false, true)
	//20
	idt_salar = def_terreno("Salar", spr_salar, #CFCBC2, idr_sal)
	idt_bauxita = def_terreno("Bauxita", spr_bauxita, #CC6845, idr_bauxita)
#endregion
terreno_max = array_length(terreno_nombre)
build_ignore = array_create(terreno_max, false)
//Ores
#region Arreglos
	ore_sprite = array_create(0, spr_hexagono)
	ore_recurso = array_create(0, 0)
	ore_size = array_create(0, 0)
#endregion
function def_ore(recurso, sprite = spr_cobre, cantidad = 50){
	array_push(ore_recurso, real(recurso))
	array_push(ore_sprite, sprite)
	array_push(ore_size, cantidad)
	return array_length(ore_recurso) - 1
}
#region Definición
	ido_cobre = def_ore(idr_cobre, spr_cobre, 80)
	ido_carbon = def_ore(idr_carbon, spr_carbon, 60)
	ido_hierro = def_ore(idr_hierro, spr_hierro, 50)
	ido_uranio = def_ore(idr_uranio_bruto, spr_uranio, 150)
#endregion
ore_max = array_length(ore_sprite)
nucleo_ores = [ido_cobre, ido_carbon, ido_hierro]
ia_ores = array_create(ore_max)
for(a = 0; a < ore_max; a++)
	ia_ores[a] = array_create(0, [0, 0])
#region Pincel
	pincel = array_create(2)
	pincel_inverso = array_create(2)
	pincel_x = [0, 0]
	pincel_y = [0, 0]
	pincel_w = [0, 0]
	pincel_h = [0, 0]
	for(a = 0; a < 2; a++){
		pincel_src = GET_SIZE[a, 0][2]
		pincel_minx = 0
		pincel_maxx = 0
		pincel_miny = 0
		pincel_maxy = 0
		len_2 = array_length(pincel_src)
		for(b = 0; b < len_2; b += 2){
			pincel_minx = min(pincel_minx, pincel_src[b])
			pincel_maxx = max(pincel_maxx, pincel_src[b])
			pincel_miny = min(pincel_miny, pincel_src[b + 1])
			pincel_maxy = max(pincel_maxy, pincel_src[b + 1])
		}
		pincel_x[a] = pincel_minx
		pincel_y[a] = pincel_miny
		pincel_w[a] = pincel_maxx - pincel_minx + 1
		pincel_h[a] = pincel_maxy - pincel_miny + 1
		pincel[a] = ds_grid_create(pincel_w[a], pincel_h[a])
		ds_grid_clear(pincel[a], 0)
		pincel_inverso[a] = ds_grid_create(pincel_w[a], pincel_h[a])
		ds_grid_clear(pincel_inverso[a], 1)
		pincel_g = pincel[a]
		pincel_gi = pincel_inverso[a]
		for(b = 0; b < len_2; b += 2){
			pincel_g[# pincel_src[b] - pincel_minx, pincel_src[b + 1] - pincel_miny] = 1
			pincel_gi[# pincel_src[b] - pincel_minx, pincel_src[b + 1] - pincel_miny] = 0
		}
	}
	terreno_paredes = array_create(0, 0)
	for(a = 0; a < terreno_max; a++)
		if terreno_pared[a]
			array_push(terreno_paredes, a)
#endregion
#region Terreno despejado
	terreno_despejado = array_create(terreno_max, idt_pasto)
	terreno_despejado[idt_pared_de_arena] = idt_arena
	terreno_despejado[idt_agua] = idt_arena
	terreno_despejado[idt_agua_salada] = idt_arena
	terreno_despejado[idt_pared_de_piedra] = idt_piedra
	terreno_despejado[idt_agua_profunda] = idt_piedra
	terreno_despejado[idt_agua_salada_profunda] = idt_piedra
	terreno_despejado[idt_petroleo] = idt_piedra
	terreno_despejado[idt_pared_de_nieve] = idt_nieve
	terreno_despejado[idt_hielo] = idt_nieve
	terreno_despejado[idt_pared_de_pasto] = idt_pasto
	terreno_despejado[idt_lava] = idt_basalto
	terreno_cinta = array_create(terreno_max, false)
	for(a = 0; a < terreno_max; a++)
		terreno_cinta[a] = terreno_caminable[a] and not terreno_pared[a]
#endregion
#region Recetas de terreno
	bioma_receta = array_create(array_length(bioma_list))
	bioma_receta[bioma_pradera] = [
		[EDITOR_INSTRUCCION_CLEAR, idt_pasto, 0, 0, -1, 0],
		[EDITOR_INSTRUCCION_PERLIN, idt_piedra, 2, 35, -1, 0],
		[EDITOR_INSTRUCCION_APERTURA, idt_piedra, idt_pasto, 1, -1, 0],
		[EDITOR_INSTRUCCION_RUIDO, 0, idt_piedra_cuprica, 10, idt_piedra, 0],
		[EDITOR_INSTRUCCION_RUIDO, 0, idt_piedra_ferrica, 11, idt_piedra, 0],
		[EDITOR_INSTRUCCION_PERLIN, idt_pared_de_pasto, 3, 32, idt_pasto, 0],
		[EDITOR_INSTRUCCION_APERTURA, idt_pared_de_pasto, idt_pasto, 1, -1, 0],
		[EDITOR_INSTRUCCION_PERLIN, idt_agua, 3, 27, idt_pasto, 0],
		[EDITOR_INSTRUCCION_CIERRE, idt_agua, 0, 1, idt_pasto, 0],
		[EDITOR_INSTRUCCION_MANCHAS, idt_petroleo, 20, 1, -1, 0],
		[EDITOR_INSTRUCCION_MANCHAS, idt_pared_de_piedra, 60, 3, idt_piedra, 0],
		[EDITOR_INSTRUCCION_MANCHAS, idt_lava, 25, 1, -1, 0],
		[EDITOR_INSTRUCCION_MANCHAS, idt_agua_salada, 30, 1, -1, 0],
		[EDITOR_INSTRUCCION_MANCHAS, idt_bauxita, 60, 2, -1, 0],
		[EDITOR_INSTRUCCION_RELLENAR, idt_agua, idt_agua_profunda, 0, -1, 0],
		[EDITOR_INSTRUCCION_RELLENAR, idt_agua_salada, idt_agua_salada_profunda, 0, -1, 0],
		[EDITOR_INSTRUCCION_BORDES, idt_agua, 0, idt_arena, idt_pasto, 0],
		[EDITOR_INSTRUCCION_BORDES, idt_agua_salada, 0, idt_arena, idt_pasto, 0],
		[EDITOR_INSTRUCCION_BORDES, idt_petroleo, 0, idt_piedra, -1, 0],
		[EDITOR_INSTRUCCION_BORDES, idt_lava, 0, idt_basalto, -1, 0],
		[EDITOR_INSTRUCCION_RUIDO, 0, idt_basalto_sulfatado, 10, idt_basalto, 0],
		[EDITOR_INSTRUCCION_MENAS, ido_cobre, 30, 4, -1, true],
		[EDITOR_INSTRUCCION_MENAS, ido_carbon, 30, 4, -1, true],
		[EDITOR_INSTRUCCION_MENAS, ido_hierro, 25, 4, -1, true],
		[EDITOR_INSTRUCCION_MENAS, ido_uranio, 30, 2, -1, true],
		[EDITOR_INSTRUCCION_NUCLEO, 15, 5, 10, -1, 0]]
	bioma_receta[bioma_desierto] = [
		[EDITOR_INSTRUCCION_CLEAR, idt_arena, 0, 0, -1, 0],
		[EDITOR_INSTRUCCION_PERLIN, idt_piedra, 3, 38, -1, 0],
		[EDITOR_INSTRUCCION_APERTURA, idt_piedra, idt_arena, 1, -1, 0],
		[EDITOR_INSTRUCCION_RUIDO, 0, idt_piedra_cuprica, 10, idt_piedra, 0],
		[EDITOR_INSTRUCCION_RUIDO, 0, idt_piedra_ferrica, 11, idt_piedra, 0],
		[EDITOR_INSTRUCCION_PERLIN, idt_pared_de_piedra, 2, 40, idt_piedra, 0],
		[EDITOR_INSTRUCCION_PERLIN, idt_pared_de_arena, 1, 28, idt_arena, 0],
		[EDITOR_INSTRUCCION_APERTURA, idt_pared_de_arena, idt_arena, 1, -1, 0],
		[EDITOR_INSTRUCCION_PERLIN, idt_salar, 3, 27, idt_arena, 0],
		[EDITOR_INSTRUCCION_CIERRE, idt_salar, 0, 1, idt_arena, 0],
		[EDITOR_INSTRUCCION_MANCHAS, idt_petroleo, 15, 2, -1, 0],
		[EDITOR_INSTRUCCION_MANCHAS, idt_lava, 25, 1, -1, 0],
		[EDITOR_INSTRUCCION_MANCHAS, idt_bauxita, 60, 2, -1, 0],
		[EDITOR_INSTRUCCION_MANCHAS, idt_agua, 30, 2, -1, 0],
		[EDITOR_INSTRUCCION_RELLENAR, idt_agua, idt_agua_profunda, 0, -1, 0],
		[EDITOR_INSTRUCCION_BORDES, idt_agua, 0, idt_pasto, idt_arena, 0],
		[EDITOR_INSTRUCCION_BORDES, idt_petroleo, 0, idt_piedra, -1, 0],
		[EDITOR_INSTRUCCION_BORDES, idt_lava, 0, idt_basalto, -1, 0],
		[EDITOR_INSTRUCCION_RUIDO, 0, idt_basalto_sulfatado, 10, idt_basalto, 0],
		[EDITOR_INSTRUCCION_MENAS, ido_cobre, 25, 4, -1, true],
		[EDITOR_INSTRUCCION_MENAS, ido_carbon, 25, 4, -1, true],
		[EDITOR_INSTRUCCION_MENAS, ido_hierro, 35, 4, -1, true],
		[EDITOR_INSTRUCCION_MENAS, ido_uranio, 30, 2, -1, true],
		[EDITOR_INSTRUCCION_NUCLEO, 15, 5, 10, -1, 0]]
	bioma_receta[bioma_nieve] = [
		[EDITOR_INSTRUCCION_CLEAR, idt_nieve, 0, 0, -1, 0],
		[EDITOR_INSTRUCCION_PERLIN, idt_hielo, 3, 33, idt_nieve, 0],
		[EDITOR_INSTRUCCION_CIERRE, idt_hielo, 0, 1, idt_nieve, 0],
		[EDITOR_INSTRUCCION_PERLIN, idt_pared_de_nieve, 2, 32, idt_nieve, 0],
		[EDITOR_INSTRUCCION_APERTURA, idt_pared_de_nieve, idt_nieve, 1, -1, 0],
		[EDITOR_INSTRUCCION_MANCHAS, idt_piedra_cuprica, 30, 3, idt_nieve, 0],
		[EDITOR_INSTRUCCION_MANCHAS, idt_piedra_ferrica, 30, 3, idt_nieve, 0],
		[EDITOR_INSTRUCCION_MANCHAS, idt_petroleo, 20, 2, idt_nieve, 0],
		[EDITOR_INSTRUCCION_MANCHAS, idt_pared_de_piedra, 25, 3, idt_nieve, 0],
		[EDITOR_INSTRUCCION_MANCHAS, idt_bauxita, 60, 2, idt_nieve, 0],
		[EDITOR_INSTRUCCION_BORDES, idt_petroleo, 0, idt_piedra, -1, 0],
		[EDITOR_INSTRUCCION_MENAS, ido_cobre, 20, 6, -1, true],
		[EDITOR_INSTRUCCION_MENAS, ido_carbon, 20, 6, -1, true],
		[EDITOR_INSTRUCCION_MENAS, ido_hierro, 30, 3, -1, true],
		[EDITOR_INSTRUCCION_MENAS, ido_uranio, 25, 3, -1, true],
		[EDITOR_INSTRUCCION_NUCLEO, 15, 5, 10, -1, 0]]
	bioma_receta[bioma_cueva] = [
		[EDITOR_INSTRUCCION_CLEAR, idt_pared_de_piedra, 0, 0, -1, 0],
		[EDITOR_INSTRUCCION_PERLIN, idt_piedra, 1, 52, -1, 0],
		[EDITOR_INSTRUCCION_CIERRE, idt_piedra, 0, 1, idt_pared_de_piedra, 0],
		[EDITOR_INSTRUCCION_APERTURA, idt_pared_de_piedra, idt_piedra, 1, -1, 0],
		[EDITOR_INSTRUCCION_MANCHAS, idt_piedra_cuprica, 30, 3, idt_piedra, 0],
		[EDITOR_INSTRUCCION_MANCHAS, idt_piedra_ferrica, 30, 3, idt_piedra, 0],
		[EDITOR_INSTRUCCION_MANCHAS, idt_petroleo, 20, 2, idt_piedra, 0],
		[EDITOR_INSTRUCCION_PERLIN, idt_lava, 3, 26, idt_piedra, 0],
		[EDITOR_INSTRUCCION_MANCHAS, idt_bauxita, 60, 2, idt_piedra, 0],
		[EDITOR_INSTRUCCION_MANCHAS, idt_agua, 30, 2, idt_piedra, 0],
		[EDITOR_INSTRUCCION_RELLENAR, idt_agua, idt_agua_profunda, 0, -1, 0],
		[EDITOR_INSTRUCCION_BORDES, idt_agua, 0, idt_piedra_cuprica, idt_piedra, 0],
		[EDITOR_INSTRUCCION_BORDES, idt_petroleo, 0, idt_piedra, -1, 0],
		[EDITOR_INSTRUCCION_BORDES, idt_lava, 0, idt_basalto, -1, 0],
		[EDITOR_INSTRUCCION_RUIDO, 0, idt_basalto_sulfatado, 10, idt_basalto, 0],
		[EDITOR_INSTRUCCION_MENAS, ido_cobre, 20, 6, -1, true],
		[EDITOR_INSTRUCCION_MENAS, ido_carbon, 20, 6, -1, true],
		[EDITOR_INSTRUCCION_MENAS, ido_hierro, 30, 3, -1, true],
		[EDITOR_INSTRUCCION_MENAS, ido_uranio, 25, 3, -1, true],
		[EDITOR_INSTRUCCION_NUCLEO, 15, 5, 10, -1, 0]]
	bioma_receta[bioma_archipielago] = [
		[EDITOR_INSTRUCCION_CLEAR, idt_agua_salada_profunda, 0, 0, -1, 0],
		[EDITOR_INSTRUCCION_PERLIN, idt_pasto, 3, 50, -1, 0],
		[EDITOR_INSTRUCCION_BORDES, idt_pasto, 0, idt_agua_salada, idt_agua_salada_profunda, 0],
		[EDITOR_INSTRUCCION_BORDES, idt_agua_salada, 0, idt_agua_salada, idt_agua_salada_profunda, 0],
		[EDITOR_INSTRUCCION_BORDES, idt_agua_salada, 0, idt_arena, idt_pasto, 0],
		[EDITOR_INSTRUCCION_MANCHAS, idt_piedra, 60, 6, idt_pasto, 0],
		[EDITOR_INSTRUCCION_RUIDO, 0, idt_piedra_cuprica, 10, idt_piedra, 0],
		[EDITOR_INSTRUCCION_RUIDO, 0, idt_piedra_ferrica, 11, idt_piedra, 0],
		[EDITOR_INSTRUCCION_MANCHAS, idt_petroleo, 20, 1, idt_pasto, 0],
		[EDITOR_INSTRUCCION_MANCHAS, idt_pared_de_piedra, 40, 3, idt_piedra, 0],
		[EDITOR_INSTRUCCION_MANCHAS, idt_pared_de_pasto, 40, 2, idt_pasto, 0],
		[EDITOR_INSTRUCCION_MANCHAS, idt_lava, 25, 1, idt_pasto, 0],
		[EDITOR_INSTRUCCION_MANCHAS, idt_bauxita, 60, 2, idt_pasto, 0],
		[EDITOR_INSTRUCCION_MANCHAS, idt_agua, 30, 2, idt_pasto, 0],
		[EDITOR_INSTRUCCION_RELLENAR, idt_agua, idt_agua_profunda, 0, -1, 0],
		[EDITOR_INSTRUCCION_BORDES, idt_agua, 0, idt_arena, idt_pasto, 0],
		[EDITOR_INSTRUCCION_BORDES, idt_petroleo, 0, idt_piedra, idt_pasto, 0],
		[EDITOR_INSTRUCCION_BORDES, idt_lava, 0, idt_basalto, -1, 0],
		[EDITOR_INSTRUCCION_RUIDO, 0, idt_basalto_sulfatado, 10, idt_basalto, 0],
		[EDITOR_INSTRUCCION_MENAS, ido_cobre, 30, 7, -1, true],
		[EDITOR_INSTRUCCION_MENAS, ido_carbon, 30, 7, -1, true],
		[EDITOR_INSTRUCCION_MENAS, ido_hierro, 25, 7, -1, true],
		[EDITOR_INSTRUCCION_MENAS, ido_uranio, 30, 3, -1, true],
		[EDITOR_INSTRUCCION_NUCLEO, 15, 5, 40, -1, 20]]
#endregion
#region Generación GPU
	gpu_gen_activa = false
	gpu_gen_metodo = GPU_METODO_HEX
	gpu_gen_forzar = GPU_FORZAR_AUTO
	gpu_gen_superficies = {}
	gpu_gen_buffers = {}
	gpu_gen_t0 = -1
	gpu_gen_t1 = -1
	gpu_gen_shaders = [sh_gen_aplicar, sh_gen_automata, sh_gen_bits, sh_gen_bordes, sh_gen_codificar, sh_gen_decodificar, sh_gen_mascara, sh_gen_max, sh_gen_morfologia, sh_gen_olas, sh_gen_perlin_final, sh_gen_perlin_nivel, sh_gen_reemplazar, sh_gen_rellenar, sh_gen_umbral]
	gpu_gen_subida = [1, 8]
	gpu_gen_bajada = [2.5, 5]
	gpu_gen_escala_cpu = os_browser = browser_not_a_browser ? 1 : 0.5
	gpu_gen_valor = array_create(EDITOR_INSTRUCCION_CIERRE + 1, -1)
	gpu_gen_valor[EDITOR_INSTRUCCION_CLEAR] = 0.3
	gpu_gen_valor[EDITOR_INSTRUCCION_PERLIN] = 25
	gpu_gen_valor[EDITOR_INSTRUCCION_CONTORNO] = 15
	gpu_gen_valor[EDITOR_INSTRUCCION_MANCHAS] = os_browser = browser_not_a_browser ? 0.2 : -1
	gpu_gen_valor[EDITOR_INSTRUCCION_BORDES] = 0.8
	gpu_gen_valor[EDITOR_INSTRUCCION_RELLENAR] = 0.9
	gpu_gen_valor[EDITOR_INSTRUCCION_AUTOMATA] = 5
	gpu_gen_valor[EDITOR_INSTRUCCION_APERTURA] = 4
	gpu_gen_valor[EDITOR_INSTRUCCION_CIERRE] = 4
	gpu_gen_valor_morfologia = 11
	gpu_gen_valor_iteracion = 4
	gpu_gen_valor_filtro = 3
	gpu_gen_valor_olas = terreno_max <= 24 ? 25 : -1
	gpu_gen_mascara_liquido = 0
	gpu_gen_mascara_pared = 0
	for(a = 0; a < terreno_max; a++){
		gpu_gen_mascara_liquido += terreno_liquido[a] * power(2, a)
		gpu_gen_mascara_pared += terreno_pared[a] * power(2, a)
	}
	gpu_gen_prueba = [
		[EDITOR_INSTRUCCION_CLEAR, idt_pasto, 0, 0, -1, 0],
		[EDITOR_INSTRUCCION_PERLIN, idt_agua_salada_profunda, 2, 45, -1, 0],
		[EDITOR_INSTRUCCION_BORDES, idt_agua_salada_profunda, 0, idt_agua_salada, idt_pasto, 0],
		[EDITOR_INSTRUCCION_MANCHAS, idt_piedra, 20, 3, idt_pasto, 0],
		[EDITOR_INSTRUCCION_MANCHAS, idt_petroleo, 20, 2, -1, 0],
		[EDITOR_INSTRUCCION_PERLIN, idt_pared_de_piedra, 3, 40, idt_piedra, 0],
		[EDITOR_INSTRUCCION_CONTORNO, idt_pared_de_nieve, 0, 25, -1, 0],
		[EDITOR_INSTRUCCION_AUTOMATA, idt_lava, 4, 2, idt_pasto, 0],
		[EDITOR_INSTRUCCION_RELLENAR, idt_pared_de_nieve, idt_pared_de_pasto, 0, -1, 0],
		[EDITOR_INSTRUCCION_BORDES, idt_lava, 0, idt_basalto, -1, 0],
		[EDITOR_INSTRUCCION_CLEAR, idt_arena, 0, 0, idt_pasto, 0],
		[EDITOR_INSTRUCCION_APERTURA, idt_pared_de_nieve, idt_nieve, 2, -1, 0],
		[EDITOR_INSTRUCCION_CIERRE, idt_agua_salada_profunda, 0, 1, idt_arena, 0],
		[EDITOR_INSTRUCCION_RUIDO, 0, idt_piedra_cuprica, 10, idt_piedra, 0]]
#endregion
//Drones
#region Arreglos
	dron_nombre = array_create(0, "")
	dron_sprite = array_create(0, spr_hexagono)
	dron_sprite_color = array_create(0, spr_hexagono)
	dron_vida_max = array_create(0, 0)
	dron_size = array_create(0, 0)
	dron_alcance = array_create(0, 0)
	dron_alcance_chunk_x = array_create(0, 0)
	dron_alcance_chunk_y = array_create(0, 0)
	dron_precio_id = array_create(0, array_create(0, 0))
	dron_precio_num = array_create(0, array_create(0, 0))
	dron_aereo = array_create(0, false)
	dron_time = array_create(0, 0)
	dron_vel = array_create(0, 0)
	dron_step = array_create(0, 0)
	dron_peso = array_create(0, 0)
#endregion
function def_dron(nombre, sprite = spr_arana, sprite_color = spr_arana_color, vida = 0, size = 0, alcance = 0, precio_id = array_create(0, 0), precio_num = array_create(0, 0), time = 0, aereo = false, vel = 2, step = infinity, peso = 1){
	array_push(dron_nombre, string(nombre))
	array_push(dron_sprite, sprite)
	array_push(dron_sprite_color, sprite_color)
	array_push(dron_vida_max, vida)
	array_push(dron_size, size)
	array_push(dron_alcance, alcance)
	array_push(dron_alcance_chunk_x, ceil(alcance / CHUNK_WIDTH / 48))
	array_push(dron_alcance_chunk_y, ceil(alcance / CHUNK_HEIGHT / 14))
	array_push(dron_precio_id, precio_id)
	array_push(dron_precio_num, precio_num)
	array_push(dron_aereo, aereo)
	array_push(dron_time, time)
	array_push(dron_vel, vel)
	array_push(dron_step, step)
	array_push(dron_peso, peso)
	return array_length(dron_nombre) - 1
}
#region Definicion
	idd_arana = def_dron("Araña", spr_arana,, 100, 20, 100, [idr_bronce, idr_acero, idr_vidrio], [15, 10, 5], 600,, 1, 12)
	idd_mula = def_dron("Mula", spr_dron,, 40, 20, 10, [idr_bronce, idr_hierro, idr_aluminio], [10, 20, 5], 900, true, 2)
	idd_kamikaze = def_dron("Kamikaze", spr_dron_explosivo,, 50, 20, 10, [idr_cobre, idr_explosivo, idr_aluminio], [10, 2, 5], 450, true, 2.5)
	idd_reparador = def_dron("Reparador", spr_reparador,, 120, 30, 50, [idr_aluminio, idr_bateria, idr_electronicos], [10, 5, 5], 1200, true, 2,, 3)
	idd_tanque = def_dron("Tanque", spr_tanque, spr_tanque_2, 1500, 50, 250, [idr_hierro, idr_acero, idr_electronicos], [60, 25, 10], 1800,, 0.8, 150, 6)
	idd_helicoptero = def_dron("Helicóptero", spr_helicoptero, spr_helicoptero_2, 400, 50, 250, [idr_bronce, idr_electronicos, idr_aluminio], [10, 20, 40], 1800, true, 2, 110, 6)
	idd_titan = def_dron("Titán", spr_titan, spr_titan_leg, 1500, 80, 400, [idr_bronce, idr_acero, idr_uranio_bruto, idr_modulos], [30, 40, 75, 5], 3000,, 1.1, 75, 15)
	idd_bombardero = def_dron("Bombardero", spr_bombardero,, 800, 50, 40, [idr_bronce, idr_aluminio, idr_uranio_bruto, idr_modulos], [30, 40, 50, 5], 6000, true, 3, 80, 12)
	idd_reconstructor = def_dron("Reconstructor", spr_reconstructor,, 100, 30, 40, [idr_aluminio, idr_bateria, idr_modulos], [30, 20, 1], 100, true, 2, 5)
	idd_minero = def_dron("Minero", spr_tanque, spr_minero, 200, 50, 50, [idr_hierro, idr_acero, idr_electronicos, idr_modulos], [50, 25, 10, 1], 1200,, 0.7, 60, 5)
	idd_barco = def_dron("Barco", spr_barco,, 300, 30, 400, [idr_acero, idr_aluminio, idr_bronce], [30, 20, 30], 800,, 1.8, 15, 3)
	idd_destructor = def_dron("Destructor", spr_destructor,, 1200, 50, 450, [idr_acero, idr_aluminio, idr_electronicos, idr_uranio_bruto], [150, 100, 50, 50], 1600,, 1.2, 200, 12)
#endregion
dron_max = array_length(dron_nombre)
dron_descripcion = array_create(dron_max, "")
drones_jugador_index = array_create(EQUIPOS)
for(a = 0; a < EQUIPOS; a++){
	drones_jugador_index[a] = array_create(dron_max, array_create(0, null_dron))
	for(b = 0; b < dron_max; b++)
		array_set(drones_jugador_index[a], b, array_create(0, null_dron))
}
//Liquidos
#region arreglos
	liquido_nombre = array_create(0, "")
	liquido_color = array_create(0, c_black)
	liquido_sprite = array_create(0, spr_hexagono)
#endregion
function def_liquido(nombre, color = c_black, sprite = spr_hexagono){
	array_push(liquido_nombre, string(nombre))
	array_push(liquido_color, color)
	array_push(liquido_sprite, sprite)
	return array_length(liquido_nombre) - 1
}
#region Definición
	idl_agua = def_liquido("Agua", #5FC8F0, spr_item_agua)
	idl_acido = def_liquido("Ácido", #FFEF00, spr_item_acido)
	idl_petroleo = def_liquido("Petróleo", #000707, spr_item_petroleo)
	idl_lava = def_liquido("Lava", #FBAF5D, spr_item_lava)
	idl_agua_salada = def_liquido("Agua Salada", #3F6E85, spr_item_agua_salada)
	idl_lubricante = def_liquido("Lubricante", #34FF00, spr_item_lubricante)
#endregion
liquido_max = array_length(liquido_nombre)
//Edificios
#region Arreglos
	edificio_sprite = array_create(0, spr_hexagono)
	edificio_sprite_2 = array_create(0, spr_hexagono)
	edificio_nombre = array_create(0, "")
	edificio_size = array_create(0, 0)
	edificio_receptor = array_create(0, false)
	edificio_emisor = array_create(0, false)
	edificio_carga_max = array_create(0, 0)
	edificio_input_all = array_create(0, false)
	edificio_input_id = array_create(0, array_create(0, 0))
	edificio_input_num = array_create(0, array_create(0, 0))
	edificio_output_all = array_create(0, false)
	edificio_output_id = array_create(0, array_create(0, 0))
	edificio_rotable = array_create(0, false)
	edificio_proceso = array_create(0, 0)
	edificio_script = array_create(0, null_function)
	edificio_draw_function = array_create(0, scr_draw_default)
	edificio_draw_estatico = array_create(0, true)
	edificio_camino = array_create(0, false)
	edificio_energia =	array_create(0, false)
	edificio_energia_consumo = array_create(0, 0)
	edificio_precio_id = array_create(0, array_create(0, 0))
	edificio_precio_num = array_create(0, array_create(0, 0))
	edificio_key = array_create(0, "")
	edificio_vida =	array_create(0, 0)
	edificio_flujo = array_create(0, false)
	edificio_flujo_liquido = array_create(0, array_create(0, 0))
	edificio_flujo_almacen = array_create(0, 0)
	edificio_flujo_consumo = array_create(0, 0)
	edificio_flujo_2_consumo = array_create(0, 0)
	edificio_arma = array_create(0, 0)
	edificio_alcance = array_create(0, 0)
	edificio_alcance_chunk_x = array_create(0, 0)
	edificio_alcance_chunk_y = array_create(0, 0)
	edificio_armas = array_create(0, false)
	edificio_inerte = array_create(0, false)
	edificio_precio = array_create(0, 0)
	edificio_prioridad = array_create(0, 0)
#endregion
function def_edificio(name, size = 1, sprite = spr_base, sprite_2 = spr_base, vida = 100, proceso = 0, accion = scr_null, draw_function = scr_draw_default, draw_estatico = true, camino = false, precio_id = array_create(0, 0), precio_num = array_create(0, 0), carga = 0, receptor = false, in_all = true, in_id = array_create(0, 0), in_num = array_create(0, 0), emisor = false, out_all = true, out_id = array_create(0, 0)){
	var a = 0, temp_edificio_output_all = array_create(0, 0)
	array_push(edificio_nombre, string(name))
	array_push(edificio_size, size)
	array_push(edificio_sprite, sprite)
	array_push(edificio_sprite_2, (sprite_2 = spr_base) ? sprite : sprite_2)
	array_push(edificio_key, "")
	array_push(edificio_rotable, (size = 2.5 or camino))
	array_push(edificio_vida, vida)
	array_push(edificio_proceso, proceso)
	array_push(edificio_script, accion)
	array_push(edificio_draw_function, draw_function)
	array_push(edificio_draw_estatico, draw_estatico)
	array_push(edificio_camino, camino)
	array_push(edificio_precio_id, precio_id)
	array_push(edificio_precio_num, precio_num)
	array_push(edificio_carga_max, carga)
	array_push(edificio_receptor, receptor)
	array_push(edificio_input_all, receptor ? in_all : false)
	if receptor and not in_all{
		array_push(edificio_input_id, in_id)
		array_push(edificio_input_num, in_num)
	}
	else{
		array_push(edificio_input_id, array_create(0, 0))
		array_push(edificio_input_num, array_create(0, 0))
	}
	array_push(edificio_emisor, emisor)
	array_push(edificio_output_all, emisor ? out_all : false)
	if emisor{
		if not out_all
			array_push(edificio_output_id, out_id)
		else{
			temp_edificio_output_all = array_create(rss_max)
			for(a = 0; a < rss_max; a++)
				temp_edificio_output_all[a] = a
			array_push(edificio_output_id, temp_edificio_output_all)
		}
	}
	else
		array_push(edificio_output_id, array_create(0, 0))
	return array_length(edificio_energia)
}
function def_edificio_2(energia = 0, agua = 0, agua_consumo = 0, agua_tipo = array_create(0, 0), arma = -1, alcance = 0, inerte = false, prioridad = 0, agua_2_consumo = 0){
	array_push(edificio_energia, (energia != 0))
	array_push(edificio_energia_consumo, energia)
	array_push(edificio_flujo, (agua > 0))
	array_push(edificio_flujo_almacen, agua)
	array_push(edificio_flujo_consumo, agua_consumo)
	array_push(edificio_flujo_liquido, agua_tipo)
	array_push(edificio_arma, arma)
	array_push(edificio_alcance, alcance)
	array_push(edificio_alcance_chunk_x, ceil(alcance / CHUNK_WIDTH / 48))
	array_push(edificio_alcance_chunk_y, ceil(alcance / CHUNK_HEIGHT / 14))
	array_push(edificio_armas, bool(alcance > 0))
	array_push(edificio_inerte, inerte)
	array_push(edificio_prioridad, prioridad)
	array_push(edificio_flujo_2_consumo, agua_2_consumo)
}
#region Definición
	id_nucleo = def_edificio("Núcleo", 3, spr_base,, 1500,,,,,,,,, true); def_edificio_2(,,,,,, true)
	id_taladro = def_edificio("Taladro", 2, spr_taladro,, 200, 120, scr_taladro,,,, [idr_cobre], [15], 20, true, false, [idr_alumina], [10], true, false, [idr_cobre, idr_carbon, idr_hierro]); def_edificio_2(, 10, 10, [idl_lubricante])
	id_cinta_transportadora = def_edificio("Cinta Transportadora", 1, spr_camino, spr_camino_diagonal, 30, 20, scr_caminos, scr_draw_cinta_transportadora, false, true, [idr_cobre], [1], 1, true,,,, true); def_edificio_2()
	id_enrutador = def_edificio("Enrutador", 1, spr_enrutador, spr_enrutador_2, 60, 10, scr_caminos, scr_draw_enrutador, false, true, [idr_cobre], [4], 1, true,,,, true); def_edificio_2()
	id_selector = def_edificio("Selector", 1, spr_selector, spr_selector_color, 60, 10, scr_caminos, scr_draw_selector, false, true, [idr_cobre], [4], 1, true,,,, true); def_edificio_2()
	id_overflow = def_edificio("Overflow", 1, spr_overflow,, 60, 10, scr_caminos, scr_draw_selector, false, true, [idr_cobre], [4], 1, true,,,, true); def_edificio_2()
	id_tunel = def_edificio("Túnel", 1, spr_tunel,, 60, 10, scr_caminos, scr_draw_camino, false,, [idr_cobre, idr_hierro], [4, 4], 1, true, true,,, true, true); def_edificio_2()
	id_horno = def_edificio("Horno", 2, spr_horno, spr_horno_encendido, 250, 150, scr_horno, scr_draw_hornos, false,, [idr_cobre, idr_hierro], [10, 20], 90, true, false, [idr_cobre, idr_carbon, idr_hierro, idr_arena, idr_alumina, idr_compuesto_incendiario, idr_sal], [10, 10, 10, 10, 10, 10, 10], true, false, [idr_bronce, idr_acero, idr_vidrio, idr_aluminio]); def_edificio_2(,,,,,,, 1)
	id_taladro_electrico = def_edificio("Taladro Eléctrico", 3, spr_taladro_electrico,, 400, 45, scr_taladro,,,, [idr_bronce, idr_acero], [20, 10], 20, true, false, [idr_alumina], [10], true, false, [idr_cobre, idr_carbon, idr_hierro, idr_arena, idr_piedra, idr_piedra_cuprica, idr_piedra_ferrica, idr_piedra_sulfatada, idr_sal, idr_bauxita]); def_edificio_2(50, 10, 10, [idl_lubricante],,,, 1)
	id_triturador = def_edificio("Triturador", 2, spr_triturador,, 250, 20, scr_triturador,, false,, [idr_cobre, idr_bronce, idr_acero], [10, 10, 15], 70, true, false, [idr_piedra, idr_piedra_cuprica, idr_piedra_ferrica, idr_piedra_sulfatada, idr_bauxita], [10, 10, 10, 10, 10], true, false, [idr_arena, idr_arena_cuprica, idr_arena_ferrica, idr_azufre, idr_alumina]); def_edificio_2(30, 10, 10, [idl_lubricante],,,, 1)
	//10
	id_generador = def_edificio("Generador", 1, spr_generador, spr_generador_encendido, 100,, scr_generador, scr_draw_hornos, false,, [idr_cobre, idr_hierro], [20, 5], 20, true, false, [idr_carbon, idr_compuesto_incendiario], [10, 10], false); def_edificio_2(-30,,,,,,, 2)
	id_cable = def_edificio("Cable", 1, spr_cable,, 30,,,,,, [idr_cobre, idr_hierro], [5, 1]); def_edificio_2(,,,,,, true)
	id_bateria = def_edificio("Batería", 1, spr_bateria,, 60,,, scr_draw_bateria, false,, [idr_cobre, idr_bateria], [20, 3]); def_edificio_2(,,,,,, true, 2)
	id_panel_solar = def_edificio("Panel Solar", 2, spr_panel_solar,, 150,, scr_panel_solar,,,, [idr_cobre, idr_hierro, idr_vidrio, idr_electronicos], [25, 5, 10, 10]); def_edificio_2(-30,,,,,,, 2)
	id_bomba_hidraulica = def_edificio("Bomba Hidráulica", 2, spr_bomba,, 200,, scr_bomba_hidraulica, scr_draw_bomba, false,, [idr_bronce, idr_hierro], [30, 10], 20, true, false, [idr_carbon, idr_compuesto_incendiario], [10, 10]); def_edificio_2(40, 60, -80,,,,, 2)
	id_tuberia = def_edificio("Tubería", 1, spr_tuberia, spr_tuberia_color, 30,,, scr_draw_liquido, false,, [idr_bronce], [2]); def_edificio_2(, 10,,,,, true)
	id_tunel_salida = def_edificio("Túnel salida", 1, spr_tunel_salida,, 60, 10, scr_caminos, scr_draw_camino, false,, [idr_cobre, idr_hierro], [4, 4], 1,,,,, true, true); def_edificio_2()
	id_energia_infinita = def_edificio("Energía Infinita", 1, spr_energia_infinita,, 100); def_edificio_2(-999_999,,,,,, true, 99)
	id_cinta_rapida = def_edificio("Cinta Rápida", 1, spr_camino_rapido, spr_camino_rapido_diagonal, 60, 10, scr_caminos, scr_draw_enrutador, false, true, [idr_bronce, idr_hierro], [1, 2], 1, true,,,, true); def_edificio_2()
	id_torre_basica = def_edificio("Torre básica", 1, spr_torre, spr_torre_2, 300, 10, scr_torres_basicas, scr_draw_armas_no_laser, false,, [idr_cobre, idr_hierro], [10, 25], 30, true, false, [idr_cobre, idr_hierro, idr_plastico], [10, 10, 10]); def_edificio_2(, 10, 10, [idl_lubricante], 0, 180,, 3)
	//20
	id_rifle = def_edificio("Rifle", 2, spr_rifle, spr_rifle_2, 400, 30, scr_torres_basicas, scr_draw_armas_no_laser, false,, [idr_bronce, idr_hierro, idr_acero], [10, 40, 10], 30, true, false, [idr_bronce, idr_acero, idr_uranio_bruto, idr_uranio_enriquecido, idr_uranio_empobrecido], [10, 10, 10, 10, 10]); def_edificio_2(, 10, 10, [idl_lubricante], 1, 300,, 3)
	id_lanzallamas = def_edificio("Lanzallamas", 2, spr_lanzallamas, spr_lanzallamas_2, 400, 1, scr_torres_basicas, scr_draw_armas_no_laser, false,, [idr_bronce, idr_hierro, idr_acero], [25, 10, 10], 20, true, false, [idr_carbon, idr_compuesto_incendiario], [10, 10]); def_edificio_2(, 10, 30, [idl_petroleo], 3, 130,, 3)
	id_planta_quimica = def_edificio("Planta Química", 3, spr_planta_quimica,, 200, 60, scr_planta_quimica,,,, [idr_bronce, idr_hierro, idr_vidrio], [30, 30, 10], 30, true, false, [idr_cobre, idr_azufre, idr_compuesto_incendiario, idr_sal], [0, 0, 0, 10], true, false, [idr_explosivo, idr_bateria]); def_edificio_2(50, 10,, [idl_acido],,,, 1)
	id_laser = def_edificio("Láser", 2.5, spr_laser, spr_laser_2, 400, 1, scr_laser,, false,, [idr_cobre, idr_acero, idr_vidrio, idr_aluminio], [30, 10, 25, 20]); def_edificio_2(200,,,, 0, 320,, 3)
	id_deposito = def_edificio("Depósito", 3, spr_deposito, spr_deposito_color, 200,,, scr_draw_liquido, false,, [idr_bronce, idr_acero], [20, 10]); def_edificio_2(, 1000,,,,, true, 1)
	id_liquido_infinito = def_edificio("Líquido Infinito", 1, spr_liquido_infinito, spr_tuberia_color, 100,,, scr_draw_liquido); def_edificio_2(, 10, -999_999,,,, true, 99)
	id_turbina = def_edificio("Turbina", 2, spr_turbina,, 160,, scr_turbina, scr_draw_bomba, false,, [idr_cobre, idr_bronce, idr_acero], [50, 20, 10], 20, true, false, [idr_carbon, idr_compuesto_incendiario], [10, 10]); def_edificio_2(-120, 10, 40, [idl_agua],,,, 2)
	id_refineria_de_metales = def_edificio("Refinería de Metales", 3, spr_refineria_minerales,, 150, 80, scr_refineria_metales,,,, [idr_bronce, idr_acero, idr_vidrio], [25, 15, 10], 90, true, false, [idr_arena_cuprica, idr_arena_ferrica, idr_uranio_bruto, idr_sal], [10, 10, 10, 10], true, false, [idr_cobre, idr_hierro, idr_uranio_enriquecido, idr_uranio_empobrecido]); def_edificio_2(50, 10, 20, [idl_acido],,,, 1)
	id_fabrica_de_drones = def_edificio("Fábrica de Drones", 2, spr_fabrica_drones, spr_fabrica_drones_diagonal, 200,, scr_fabrica_drones,,,, [idr_cobre, idr_bronce, idr_acero, idr_vidrio], [30, 10, 10, 20], 20, true, false, array_create(0, 0), array_create(0, 0)); def_edificio_2(120, 10, 10, [idl_lubricante],,,, 3)
	id_recurso_infinito = def_edificio("Recurso Infinito", 1, spr_recurso_infinito, spr_selector_color, 100,, scr_recurso_infinito, scr_draw_selector,,,,,,,,,, true, true); def_edificio_2(,,,,,,, 99)
	//30
	id_bomba_de_evaporacion = def_edificio("Bomba de Evaporación", 1, spr_bomba_evaporacion, spr_tuberia_color, 30,, scr_bomba_evaporacion, scr_draw_liquido, false,, [idr_bronce, idr_hierro], [10, 15]); def_edificio_2(, 10, -5, [idl_agua],,,, 2)
	id_horno_de_lava = def_edificio("Horno de Lava", 2.5, spr_horno_lava, spr_horno_lava_encendido, 400, 70, scr_horno_sin_combustible,,,, [idr_acero, idr_concreto], [20, 15], 70, true, false, [idr_cobre, idr_hierro, idr_arena, idr_alumina, idr_sal], [10, 10, 10, 10, 10], true, false, [idr_bronce, idr_acero, idr_vidrio, idr_aluminio]); def_edificio_2(, 10, 45, [idl_lava],,,, 1)
	id_generador_geotermico = def_edificio("Generador Geotérmico", 2, spr_generador_geotermico,, 200,, scr_generador_geotermico, scr_draw_bomba, false,, [idr_cobre, idr_acero, idr_concreto], [50, 20, 20]); def_edificio_2(-90, 10, 30, [idl_agua, idl_agua_salada],,,, 2)
	id_taladro_de_explosion = def_edificio("Taladro de Explosión", 3, spr_taladro_explosivo,, 300, 300, scr_taladro_explosion,,,, [idr_hierro, idr_acero, idr_concreto], [100, 40, 30], 40, true, false, [idr_explosivo], [10], true, false, [idr_cobre, idr_carbon, idr_hierro, idr_piedra, idr_arena, idr_piedra_cuprica, idr_piedra_ferrica, idr_piedra_sulfatada, idr_uranio_bruto, idr_sal, idr_bauxita]); def_edificio_2(,,,,,,, 1)
	id_muro = def_edificio("Muro", 1, spr_muro,, 500,,,,,, [idr_concreto], [2]); def_edificio_2(,,,,,, true, -1)
	id_puerto_de_carga = def_edificio("Puerto de Carga", 2, spr_punto_carga,, 150,,,,,, [idr_cobre, idr_bronce, idr_aluminio], [25, 10, 15]); def_edificio_2(,,,,,,, 1)
	id_ensambladora = def_edificio("Ensambladora", 2.5, spr_ensambladora,, 250, 240, scr_ensambladora,,,, [idr_hierro, idr_bronce, idr_acero, idr_vidrio], [25, 15, 10, 10], 40, true, false, [idr_cobre, idr_plastico], [10, 10], true, false, [idr_electronicos]); def_edificio_2(70,,,,,,, 1)
	id_planta_nuclear = def_edificio("Planta Nuclear", 4, spr_planta_nuclear,, 500,, scr_planta_nuclear,,,, [idr_cobre, idr_acero, idr_concreto, idr_electronicos], [400, 80, 50, 20], 10, true, false, [idr_uranio_enriquecido], [10]); def_edificio_2(-500, 150, 200, [idl_agua, idl_agua_salada],,,, 3)
	id_torre_de_alta_tension = def_edificio("Torre de Alta Tensión", 2, spr_cable_tension,, 150,,,,,, [idr_cobre, idr_acero, idr_vidrio, idr_aluminio], [20, 5, 3, 5]); def_edificio_2(5,,,,,, true, 1)
	id_perforadora_de_petroleo = def_edificio("Perforadora de Petróleo", 3, spr_perforadora,, 200,, scr_perforadora_petroleo, scr_draw_bomba, false,, [idr_bronce, idr_acero, idr_concreto], [20, 15, 20]); def_edificio_2(80, 10, -40, [idl_petroleo],,,, 2)
	//40
	id_mortero = def_edificio("Mortero", 3, spr_mortero, spr_mortero_2, 600, 120, scr_torres_basicas, scr_draw_armas_no_laser, false,, [idr_acero, idr_concreto], [50, 30], 30, true, false, [idr_compuesto_incendiario, idr_explosivo, idr_uranio_bruto, idr_uranio_enriquecido, idr_uranio_empobrecido], [10, 10, 10, 10, 10]); def_edificio_2(,,,, 2, 600,, 3)
	id_procesador = def_edificio("Procesador", 2, spr_procesador,, 100,, scr_procesador,,,, [idr_cobre, idr_plastico, idr_electronicos, idr_aluminio], [50, 20, 20, 10]); def_edificio_2(10,,,,,,, 1)
	id_mensaje = def_edificio("Mensaje", 1, spr_mensaje,, 50,,,,,, [idr_cobre, idr_electronicos], [15, 3]); def_edificio_2(,,,,,, true, 1)
	id_memoria = def_edificio("Memoria", 1, spr_memoria,, 50,,,,,, [idr_cobre, idr_electronicos], [15, 3]); def_edificio_2(,,,,,, true, 1)
	id_torre_reparadora = def_edificio("Torre Reparadora", 2, spr_torre_reparadora, spr_torre_reparadora_2, 100,, scr_torre_reparadora, scr_draw_armas_no_laser, false,, [idr_cobre, idr_hierro, idr_vidrio], [40, 25, 15]); def_edificio_2(40,,,, 0, 200,, 3)
	id_tuberia_subterranea = def_edificio("Tubería Subterránea", 1, spr_tuberia_subterranea,, 30,,,,,, [idr_hierro, idr_bronce], [5, 5]); def_edificio_2(, 10,,,,, true)
	id_onda_de_choque = def_edificio("Onda de Choque", 2, spr_onda_de_choque,, 800, 150, scr_onda_choque, scr_draw_armas_no_laser,,, [idr_cobre, idr_bateria, idr_electronicos], [80, 10, 10]); def_edificio_2(300,,,, 0, 100,, 3)
	id_muro_reforzado = def_edificio("Muro Reforzado", 2, spr_muro_reforzado,, 2400,,,,,, [idr_acero, idr_concreto, idr_uranio_bruto], [3, 3, 1]); def_edificio_2(,,,,,, true, -1)
	id_silo_de_misiles = def_edificio("Silo de Misiles", 4, spr_silo_de_misiles,, 1600, 1200, scr_silo_misiles,,,, [idr_cobre, idr_bronce, idr_hierro, idr_concreto, idr_electronicos], [500, 100, 500, 100, 50], 200, true, false); def_edificio_2(300, 10, 200, [idl_petroleo],,,, 4)
	id_planta_de_enriquecimiento = def_edificio("Planta de Enriquecimiento", 4, spr_planta_breeding,, 600, 600, scr_planta_enriquecimiento,,,, [idr_cobre, idr_acero, idr_concreto, idr_electronicos, idr_uranio_bruto], [250, 80, 120, 50, 100], 21, true, false, [idr_uranio_enriquecido, idr_uranio_empobrecido], [20, 1], true, false, [idr_uranio_enriquecido]); def_edificio_2(200, 10, 150, [idl_agua, idl_agua_salada],,,, 2)
	//50
	id_almacen = def_edificio("Almacén", 2, spr_almacen,, 400,, scr_almacen,,,, [idr_hierro, idr_acero], [20, 10], 100, true, true,,, true, true); def_edificio_2(,,,,,,, 1)
	id_fabrica_de_concreto = def_edificio("Fábrica de Concreto", 3, spr_fabrica_de_concreto,, 300, 60, scr_fabrica_de_concreto, scr_draw_bomba, false,, [idr_hierro, idr_bronce, idr_acero], [40, 25, 10], 60, true, false, [idr_arena, idr_arena_cuprica, idr_arena_ferrica, idr_alumina, idr_piedra, idr_piedra_cuprica, idr_piedra_ferrica, idr_piedra_sulfatada], [10, 10, 10, 10, 10, 10, 10, 10], true, false, [idr_concreto]); def_edificio_2(, 10, 30, [idl_agua],,,, 1)
	id_pantalla = def_edificio("Pantalla", 3, spr_pantalla,, 100,,, scr_draw_pantalla, false,, [idr_cobre, idr_vidrio, idr_plastico, idr_electronicos], [40, 15, 10, 20]); def_edificio_2()
	id_refineria_de_petroleo = def_edificio("Refinería de Petróleo", 4, spr_refineria_de_petroleo,, 400, 50, scr_refineria_petroleo,,,, [idr_cobre, idr_bronce, idr_acero, idr_concreto, idr_vidrio], [50, 30, 20, 40, 50], 40, true, false, [idr_sal], [10], true, false, [idr_azufre, idr_compuesto_incendiario, idr_plastico]); def_edificio_2(240, 10, 125, [idl_petroleo],,,, 2)
	id_planta_de_reciclaje = def_edificio("Planta de Reciclaje", 3, spr_planta_de_reciclaje,, 300,, scr_planta_de_reciclaje,,,, [idr_bronce, idr_hierro, idr_vidrio, idr_concreto], [20, 50, 15, 15], 100,,,,, true, true); def_edificio_2(60, 10, 20, [idl_acido],,,, 1)
	id_planta_desalinizadora = def_edificio("Planta Desalinizadora", 2, spr_planta_desalinizadora,, 200, 60, scr_planta_desalinizadora, scr_draw_bomba, false,, [idr_cobre, idr_bronce, idr_vidrio], [40, 10, 15], 10,,,,, true, false, [idr_sal]); def_edificio_2(20, 10, 30, [idl_agua_salada, idl_agua],,,, 1, -30)
	id_extractor_atmosferico = def_edificio("Extractor Atmosférico", 2.5, spr_extractor_atmosferico,, 200,, scr_extractor_agua,,, false, [idr_cobre, idr_bronce, idr_vidrio, idr_electronicos], [30, 15, 10, 5]); def_edificio_2(40, 10, -6, [idl_agua],,,, 1)
	id_cruce = def_edificio("Cruce", 1, spr_cruce,,,,,,,, [idr_cobre], [4]); def_edificio_2(,,,,,, true)
	id_modulo = def_edificio("Módulo", 1, spr_item_modulo,,,,,,,, [idr_modulos], [1]); def_edificio_2(,,,,,, true)
	id_fabrica_de_drones_grande = def_edificio("Fábrica de Drones Grande", 3, spr_fabrica_drones_grande,, 400,, scr_fabrica_drones,,,, [idr_cobre, idr_hierro, idr_acero, idr_electronicos, idr_uranio_bruto], [200, 150, 40, 100, 40], 20, true, false, array_create(0, 0), array_create(0, 0)); def_edificio_2(250, 10, 10, [idl_acido],,,, 3)
	//60
	id_cinta_grande = def_edificio("Cinta Grande", 2, spr_cinta_grande, spr_cinta_grande_diagonal, 80, 30, scr_cinta_grande,,,, [idr_bronce, idr_hierro], [5, 15]); def_edificio_2()
	id_mina = def_edificio("Mina", 1, spr_mina, spr_mina_naval,,,, scr_draw_mina, false,, [idr_hierro, idr_explosivo], [5, 2]); def_edificio_2(,,,,,, true, -2)
	id_fabrica_de_lubricante = def_edificio("Fábrica de Lubricante", 3, spr_fabrica_de_lubricante,, 200, 30, scr_fabrica_de_lubricante, scr_draw_bomba, false,, [idr_acero, idr_vidrio, idr_bronce], [20, 20, 30]); def_edificio_2(50, 10, 30, [idl_petroleo, idl_lubricante],,,,, -30)
	id_antena = def_edificio("Antena", 1, spr_antena,, 80,,,,,, [idr_cobre, idr_hierro, idr_electronicos], [20, 10, 5]); def_edificio_2()
	id_horno_electrico = def_edificio("Horno eléctrico", 3, spr_horno_electrico, spr_horno_electrico_encendido, 500, 90, scr_horno_sin_combustible, scr_draw_horno_electrico, false,, [idr_acero, idr_concreto, idr_electronicos], [40, 30, 20], 50, true, false, [idr_cobre, idr_hierro, idr_arena, idr_alumina], [10, 10, 10, 10], true, false, [idr_bronce, idr_acero, idr_vidrio, idr_aluminio]); def_edificio_2(80,,,,,,, 1)
	id_cinta_reforzada = def_edificio("Cinta Transportadora Reforzada", 1, spr_camino, spr_camino_diagonal, 90, 20, scr_caminos, scr_draw_cinta_transportadora, false, true, [idr_cobre], [2], 1, true,,,, true); def_edificio_2()
	id_cinta_rapida_reforzada = def_edificio("Cinta Rápida Reforzada", 1, spr_camino_rapido, spr_camino_rapido_diagonal, 180, 10, scr_caminos, scr_draw_enrutador, false, true, [idr_bronce, idr_hierro], [2, 4], 1, true,,,, true); def_edificio_2()
#endregion
#region Categorias
	categoria_edificios = [
		[id_cinta_transportadora, id_cinta_rapida, id_cruce, id_enrutador, id_selector, id_overflow, id_tunel, id_almacen, id_cinta_reforzada, id_cinta_rapida_reforzada],
		[id_taladro, id_taladro_electrico, id_taladro_de_explosion, id_perforadora_de_petroleo, id_extractor_atmosferico],
		[id_horno, id_triturador, id_fabrica_de_concreto, id_ensambladora, id_planta_quimica, id_refineria_de_petroleo, id_refineria_de_metales, id_horno_de_lava, id_planta_de_enriquecimiento, id_fabrica_de_lubricante, id_horno_electrico],
		[id_cable, id_torre_de_alta_tension, id_bateria, id_generador, id_turbina, id_panel_solar, id_generador_geotermico, id_planta_nuclear],
		[id_tuberia, id_tuberia_subterranea, id_bomba_de_evaporacion, id_bomba_hidraulica, id_deposito, id_planta_desalinizadora],
		[id_torre_basica, id_rifle, id_lanzallamas, id_laser, id_mortero, id_onda_de_choque, id_torre_reparadora, id_muro, id_muro_reforzado, id_silo_de_misiles, id_mina],
		[id_procesador, id_mensaje, id_memoria, id_pantalla, id_antena, id_modulo],
		[id_fabrica_de_drones, id_fabrica_de_drones_grande, id_cinta_grande, id_puerto_de_carga, id_planta_de_reciclaje],
		[id_nucleo, id_recurso_infinito, id_energia_infinita, id_liquido_infinito]]
	len_2 = array_length(categoria_edificios)
	for(a = 0; a < len_2; a++){
		len_3 = array_length(categoria_edificios[a])
		for(b = 0; b < len_3; b++){
			if b < 10
				edificio_key[categoria_edificios[a, b]] = $"{a + 1}{(b + 1) mod 10}"
			else
				edificio_key[categoria_edificios[a, b]] = $"{a + 1}{chr(ord("A") + b - 10)}"
		}
	}
	categoria_nombre = ["Transporte", "Extracción", "Producción", "Electricidad", "Líquidos", "Defensa", "Lógica", "Drones", "Especial"]
#endregion
#region Planta Quimica
	planta_quimica_receta = ["Ácido", "Explosivos", "Baterías"]
	planta_quimica_sprite = [spr_item_acido, spr_item_explosivos, spr_item_bateria]
	planta_quimica_descripcion = [
		"Utiliza Azufre y energía para producir Ácido",
		"Utiliza Ácido y Compuesto incendiario para producir Explosivos",
		"Utiliza Ácido, Cobre y energía para producir Baterías"]
	for(a = array_length(planta_quimica_descripcion) - 1; a >= 0; a--)
		planta_quimica_descripcion[a] = text_wrap(planta_quimica_descripcion[a], 300)
#endregion
#region Triturador
	triturador_receta = [
		[idr_piedra, idr_arena],
		[idr_piedra_cuprica, idr_arena_cuprica],
		[idr_piedra_ferrica, idr_arena_ferrica],
		[idr_piedra_sulfatada, idr_azufre],
		[idr_bauxita, idr_alumina]]
#endregion
edificio_max = array_length(edificio_nombre)
edificio_descripcion = array_create(edificio_max, "")
edificio_tecnologia = array_create(EQUIPOS)
edificio_tecnologia_desbloqueable = array_create(EQUIPOS)
for(a = 0; a < EQUIPOS; a++){
	edificio_tecnologia[a] = array_create(edificio_max, false)
	edificio_tecnologia_desbloqueable[a] = array_create(edificio_max, false)
}
mision_edificios = array_create(edificio_max, true)
categorias_disponibles()
edificio_rotable[id_tunel] = true
edificio_rotable[id_fabrica_de_drones] = true
edificio_rotable[id_cinta_grande] = true
edificio_input_all[id_tunel_salida] = true
edificio_energia[id_cable] = true
edificio_energia[id_bateria] = true
edificio_energia[id_torre_de_alta_tension] = true
edificio_key[id_energia_infinita] = "4Z"
edificio_key[id_liquido_infinito] = "5Z"
edificio_key[id_recurso_infinito] = "1Z"
#region Arreglos de optimización
	#region Tags de terrenos
		#region terreno_piedras
			tag_terreno_piedras = array_create(terreno_max, false)
			tag_terreno_piedras[idt_piedra] = true
			tag_terreno_piedras[idt_piedra_cuprica] = true
			tag_terreno_piedras[idt_piedra_ferrica] = true
		#endregion
		#region terreno_liquido
			tag_terreno_liquido = array_create(terreno_max, -1)
			tag_terreno_liquido[idt_agua] = idl_agua
			tag_terreno_liquido[idt_agua_profunda] = idl_agua
			tag_terreno_liquido[idt_agua_salada] = idl_agua_salada
			tag_terreno_liquido[idt_agua_salada_profunda] = idl_agua_salada
			tag_terreno_liquido[idt_petroleo] = idl_petroleo
			tag_terreno_liquido[idt_lava] = idl_lava
		#endregion
		#region agua
			tag_agua = array_create(terreno_max, false)
			tag_agua[idt_agua] = true
			tag_agua[idt_agua_profunda] = true
			tag_agua[idt_agua_salada] = true
			tag_agua[idt_agua_salada_profunda] = true
		#endregion
		#region agua_dulce
			tag_agua_dulce = array_create(terreno_max, false)
			tag_agua_dulce[idt_agua] = true
			tag_agua_dulce[idt_agua_profunda] = true
		#endregion
		#region agua_salada
			tag_agua_salada = array_create(terreno_max, false)
			tag_agua_salada[idt_agua_salada] = true
			tag_agua_salada[idt_agua_salada_profunda] = true
		#endregion
		#region agua_baja
			tag_agua_baja = array_create(terreno_max, false)
			tag_agua_baja[idt_agua] = true
			tag_agua_baja[idt_agua_salada] = true
		#endregion
		#region agua_profunda
			tag_agua_profunda = array_create(terreno_max, false)
			tag_agua_profunda[idt_agua_profunda] = true
			tag_agua_profunda[idt_agua_salada_profunda] = true
		#endregion
	#endregion
	#region Tags de ores
		#region ore_piedras
			tag_ore_piedras = array_create(ore_max, false)
			tag_ore_piedras[ido_cobre] = true
			tag_ore_piedras[ido_hierro] = true
		#endregion
		#region ore_taladro
			tag_ore_taladro = array_create(ore_max, false)
			tag_ore_taladro[ido_cobre] = true
			tag_ore_taladro[ido_hierro] = true
			tag_ore_taladro[ido_carbon] = true
		#endregion
	#endregion
	#region Tags de recursos
		#region recurso_piedra
			tag_recurso_piedra = array_create(rss_max, false)
			tag_recurso_piedra[idr_piedra] = true
			tag_recurso_piedra[idr_piedra_cuprica] = true
			tag_recurso_piedra[idr_piedra_ferrica] = true
			tag_recurso_piedra[idr_piedra_sulfatada] = true
		#endregion
		#region recurso_arena
			tag_recurso_arena = array_create(rss_max, false)
			tag_recurso_arena[idr_arena] = true
			tag_recurso_arena[idr_arena_cuprica] = true
			tag_recurso_arena[idr_arena_ferrica] = true
			tag_recurso_arena[idr_alumina] = true
		#endregion
		#region recurso_sin_mision
			tag_recurso_sin_mision = array_create(rss_max, false)
			tag_recurso_sin_mision[idr_piedra_sulfatada] = true
			tag_recurso_sin_mision[idr_piedra_cuprica] = true
			tag_recurso_sin_mision[idr_piedra_ferrica] = true
			tag_recurso_sin_mision[idr_arena_cuprica] = true
			tag_recurso_sin_mision[idr_arena_ferrica] = true
			tag_recurso_sin_mision[idr_alumina] = true
			tag_recurso_sin_mision[idr_uranio_enriquecido] = true
			tag_recurso_sin_mision[idr_uranio_empobrecido] = true
		#endregion
		#region recurso_inutil
			tag_recurso_inutil = array_create(rss_max, false)
			tag_recurso_inutil[idr_arena] = true
			tag_recurso_inutil[idr_arena_cuprica] = true
			tag_recurso_inutil[idr_arena_ferrica] = true
			tag_recurso_inutil[idr_piedra] = true
			tag_recurso_inutil[idr_piedra_cuprica] = true
			tag_recurso_inutil[idr_piedra_ferrica] = true
			tag_recurso_inutil[idr_piedra_sulfatada] = true
			tag_recurso_inutil[idr_carbon] = true
			tag_recurso_inutil[idr_compuesto_incendiario] = true
			tag_recurso_inutil[idr_azufre] = true
		#endregion
		#region recurso_uranio
			tag_recurso_uranio = array_create(rss_max, false)
			tag_recurso_uranio[idr_uranio_bruto] = true
			tag_recurso_uranio[idr_uranio_empobrecido] = true
			tag_recurso_uranio[idr_uranio_enriquecido] = true
		#endregion
	#endregion
	#region Tags de líquidos
		#region liquido_agua
			tag_liquido_agua = array_create(liquido_max, false)
			tag_liquido_agua[idl_agua] = true
			tag_liquido_agua[idl_agua_salada] = true
		#endregion
	#endregion
	#region Tags de drones
		#region drones_terrestres
			tag_drones_terrestres = array_create(dron_max, false)
			tag_drones_terrestres[idd_arana] = true
			tag_drones_terrestres[idd_tanque] = true
			tag_drones_terrestres[idd_titan] = true
		#endregion
		#region drones_de_ataque
			tag_drones_de_ataque = array_create(dron_max, false)
			tag_drones_de_ataque[idd_arana] = true
			tag_drones_de_ataque[idd_kamikaze] = true
			tag_drones_de_ataque[idd_tanque] = true
			tag_drones_de_ataque[idd_helicoptero] = true
			tag_drones_de_ataque[idd_titan] = true
			tag_drones_de_ataque[idd_bombardero] = true
		#endregion
		#region dron_target_air
			tag_dron_target_air = array_create(dron_max, true)
			tag_dron_target_air[idd_titan] = false
			tag_dron_target_air[idd_destructor] = false
		#endregion
		#region dron_tono
			dron_tono = array_create(dron_max, 0)
			dron_tono[idd_helicoptero] = 0.8
			dron_tono[idd_tanque] = 0.7
			dron_tono[idd_destructor] = 0.6
			dron_tono[idd_titan] = 0.5
		#endregion
		#region dron_marino
			tag_dron_marino = array_create(dron_max, false)
			tag_dron_marino[idd_barco] = true
			tag_dron_marino[idd_destructor] = true
		#endregion
		#region dron_seleccionable
			tag_dron_seleccionable = array_create(dron_max, false)
			tag_dron_seleccionable[idd_arana] = true
			tag_dron_seleccionable[idd_kamikaze] = true
			tag_dron_seleccionable[idd_helicoptero] = true
			tag_dron_seleccionable[idd_bombardero] = true
			tag_dron_seleccionable[idd_minero] = true
			tag_dron_seleccionable[idd_tanque] = true
			tag_dron_seleccionable[idd_titan] = true
			tag_dron_seleccionable[idd_barco] = true
			tag_dron_seleccionable[idd_destructor] = true
			tag_dron_seleccionable[idd_mula] = true
		#endregion
	#endregion
	#region Tags de edificios
		#region camino_o_tunel
			tag_camino_o_tunel = array_create(edificio_max, false)
			tag_camino_o_tunel[id_cinta_transportadora] = true
			tag_camino_o_tunel[id_enrutador] = true
			tag_camino_o_tunel[id_selector] = true
			tag_camino_o_tunel[id_overflow] = true
			tag_camino_o_tunel[id_cinta_rapida] = true
			tag_camino_o_tunel[id_tunel] = true
			tag_camino_o_tunel[id_tunel_salida] = true
			tag_camino_o_tunel[id_cinta_reforzada] = true
			tag_camino_o_tunel[id_cinta_rapida_reforzada] = true
		#endregion
		#region municion_armas
			tag_municion_armas = array_create(edificio_max, false)
			tag_municion_armas[id_torre_basica] = true
			tag_municion_armas[id_rifle] = true
			tag_municion_armas[id_lanzallamas] = true
			tag_municion_armas[id_mortero] = true
		#endregion
		#region generadores_de_humo
			tag_generadores_de_humo = array_create(edificio_max, false)
			tag_generadores_de_humo[id_generador] = true
			tag_generadores_de_humo[id_turbina] = true
			tag_generadores_de_humo[id_planta_nuclear] = true
			tag_generadores_de_humo[id_horno] = true
			tag_generadores_de_humo[id_bomba_hidraulica] = true
			tag_generadores_de_humo[id_generador_geotermico] = true
			tag_generadores_de_humo[id_refineria_de_petroleo] = true
		#endregion
		#region dron_encima
			tag_dron_encima = array_create(edificio_max, false)
			tag_dron_encima[id_fabrica_de_drones] = true
			tag_dron_encima[id_planta_de_reciclaje] = true
			tag_dron_encima[id_fabrica_de_drones_grande] = true
			tag_dron_encima[id_cinta_grande] = true
		#endregion
		#region mostrar_combustion
			tag_mostrar_combustion = array_create(edificio_max, false)
			tag_mostrar_combustion[id_generador] = true
			tag_mostrar_combustion[id_turbina] = true
			tag_mostrar_combustion[id_planta_nuclear] = true
		#endregion
		#region apagado_gradual
			tag_apagado_gradual = array_create(edificio_max, false)
			tag_apagado_gradual[id_horno] = true
			tag_apagado_gradual[id_generador] = true
			tag_apagado_gradual[id_turbina] = true
			tag_apagado_gradual[id_planta_nuclear] = true
			tag_apagado_gradual[id_planta_quimica] = true
			tag_apagado_gradual[id_bomba_hidraulica] = true
		#endregion
		#region liquido_obligatorio
			tag_liquido_obligatorio = array_create(edificio_max, false)
			tag_liquido_obligatorio[id_planta_quimica] = true
			tag_liquido_obligatorio[id_turbina] = true
			tag_liquido_obligatorio[id_refineria_de_metales] = true
			tag_liquido_obligatorio[id_horno_de_lava] = true
			tag_liquido_obligatorio[id_generador_geotermico] = true
			tag_liquido_obligatorio[id_planta_nuclear] = true
			tag_liquido_obligatorio[id_silo_de_misiles] = true
			tag_liquido_obligatorio[id_planta_de_enriquecimiento] = true
			tag_liquido_obligatorio[id_fabrica_de_concreto] = true
			tag_liquido_obligatorio[id_refineria_de_petroleo] = true
			tag_liquido_obligatorio[id_planta_de_reciclaje] = true
			tag_liquido_obligatorio[id_planta_desalinizadora] = true
			tag_liquido_obligatorio[id_fabrica_de_drones_grande] = true
		#endregion
		#region construible_en_liquido
			tag_construible_en_liquido = array_create(edificio_max, false)
			tag_construible_en_liquido[id_bomba_hidraulica] = true
			tag_construible_en_liquido[id_bomba_de_evaporacion] = true
			tag_construible_en_liquido[id_tuberia] = true
			tag_construible_en_liquido[id_generador_geotermico] = true
			tag_construible_en_liquido[id_tuberia_subterranea] = true
			tag_construible_en_liquido[id_mina] = true
		#endregion
		#region generadores_de_humo_combustion
			tag_generadores_de_humo_combustion = array_create(edificio_max, false)
			tag_generadores_de_humo_combustion[id_generador] = true
			tag_generadores_de_humo_combustion[id_turbina] = true
			tag_generadores_de_humo_combustion[id_planta_nuclear] = true
			tag_generadores_de_humo_combustion[id_horno] = true
			tag_generadores_de_humo_combustion[id_bomba_hidraulica] = true
		#endregion
		#region edificio_seteable
			tag_edificio_seteable = array_create(edificio_max, false)
			tag_edificio_seteable[id_selector] = true
			tag_edificio_seteable[id_overflow] = true
			tag_edificio_seteable[id_recurso_infinito] = true
			tag_edificio_seteable[id_liquido_infinito] = true
			tag_edificio_seteable[id_planta_quimica] = true
			tag_edificio_seteable[id_refineria_de_petroleo] = true
			tag_edificio_seteable[id_fabrica_de_drones] = true
			tag_edificio_seteable[id_silo_de_misiles] = true
			tag_edificio_seteable[id_fabrica_de_drones_grande] = true
			tag_edificio_seteable[id_antena] = true
			tag_edificio_seteable[id_puerto_de_carga] = true
		#endregion
		#region edificio_construible
			tag_edificio_construible = array_create(edificio_max, true)
			tag_edificio_construible[id_nucleo] = false
			tag_edificio_construible[id_tunel_salida] = false
			tag_edificio_construible[id_energia_infinita] = false
			tag_edificio_construible[id_liquido_infinito] = false
			tag_edificio_construible[id_recurso_infinito] = false
		#endregion
		#region edificio_piedra
			tag_edificio_piedra = array_create(edificio_max, false)
			tag_edificio_piedra[id_nucleo] = true
			tag_edificio_piedra[id_fabrica_de_concreto] = true
		#endregion
		#region edificio_uranio
			tag_edificio_uranio = array_create(edificio_max, false)
			tag_edificio_uranio[id_nucleo] = true
			tag_edificio_uranio[id_rifle] = true
			tag_edificio_uranio[id_mortero] = true
			tag_edificio_uranio[id_fabrica_de_drones_grande] = true
		#endregion
		#region edificio_generador
			tag_edificio_generador = array_create(edificio_max, false)
			tag_edificio_generador[id_generador] = true
			tag_edificio_generador[id_bateria] = true
			tag_edificio_generador[id_panel_solar] = true
			tag_edificio_generador[id_energia_infinita] = true
			tag_edificio_generador[id_turbina] = true
			tag_edificio_generador[id_generador_geotermico] = true
			tag_edificio_generador[id_planta_nuclear] = true
			tag_edificio_generador[id_torre_de_alta_tension] = true
		#endregion
		#region edificio_tuberia
			tag_edificio_tuberia = array_create(edificio_max, false)
			tag_edificio_tuberia[id_tuberia] = true
			tag_edificio_tuberia[id_deposito] = true
			tag_edificio_tuberia[id_liquido_infinito] = true
			tag_edificio_tuberia[id_tuberia_subterranea] = true
		#endregion
		#region edificio_liquido_seleccionable
			tag_edificio_liquido_seleccionable = array_create(edificio_max, false)
			tag_edificio_liquido_seleccionable[id_tuberia] = true
			tag_edificio_liquido_seleccionable[id_deposito] = true
			tag_edificio_liquido_seleccionable[id_tuberia_subterranea] = true
			tag_edificio_liquido_seleccionable[id_liquido_infinito] = true
		#endregion
		#region edificio_salida_triple
			tag_edificio_salida_triple = array_create(edificio_max, false)
			tag_edificio_salida_triple[id_enrutador] = true
			tag_edificio_salida_triple[id_selector] = true
			tag_edificio_salida_triple[id_overflow] = true
			tag_edificio_salida_triple[id_tunel_salida] = true
		#endregion
		#region edificio_entrada_triple
			tag_edificio_entrada_triple = array_create(edificio_max, false)
			tag_edificio_entrada_triple[id_enrutador] = true
			tag_edificio_entrada_triple[id_selector] = true
			tag_edificio_entrada_triple[id_overflow] = true
		#endregion
		#region edificio_cinta
			tag_edificio_cinta = array_create(edificio_max, false)
			tag_edificio_cinta[id_cinta_rapida] = true
			tag_edificio_cinta[id_cinta_transportadora] = true
			tag_edificio_cinta[id_cinta_reforzada] = true
			tag_edificio_cinta[id_cinta_rapida_reforzada] = true
		#endregion
		#region edificio_cinta_reforzada
			tag_edificio_cinta_reforzada = array_create(edificio_max, false)
			tag_edificio_cinta_reforzada[id_cinta_reforzada] = true
			tag_edificio_cinta_reforzada[id_cinta_rapida_reforzada] = true
		#endregion
		#region edificio_tunel
			tag_edificio_tunel = array_create(edificio_max, false)
			tag_edificio_tunel[id_tunel] = true
			tag_edificio_tunel[id_tunel_salida] = true
		#endregion
		#region edificio_desvio
			tag_edificio_desvio = array_create(edificio_max, false)
			tag_edificio_desvio[id_selector] = true
			tag_edificio_desvio[id_overflow] = true
		#endregion
		#region edificio_solido
			tag_edificio_solido = array_create(edificio_max, true)
			tag_edificio_solido[id_cinta_transportadora] = false
			tag_edificio_solido[id_cinta_rapida] = false
			tag_edificio_solido[id_cinta_reforzada] = false
			tag_edificio_solido[id_cinta_rapida_reforzada] = false
			tag_edificio_solido[id_cinta_grande] = false
			tag_edificio_solido[id_cable] = false
			tag_edificio_solido[id_tuberia] = false
			tag_edificio_solido[id_tuberia_subterranea] = false
			tag_edificio_solido[id_tunel] = false
			tag_edificio_solido[id_tunel_salida] = false
			tag_edificio_solido[id_enrutador] = false
			tag_edificio_solido[id_selector] = false
			tag_edificio_solido[id_overflow] = false
			tag_edificio_solido[id_cruce] = false
			tag_edificio_solido[id_mina] = false
		#endregion
		#region edificio_target_air
			tag_edificio_target_air = array_create(edificio_max, true)
			tag_edificio_target_air[id_mortero] = false
		#endregion
		#region edificio_fabrica_drones
			tag_edificio_fabrica_drones = array_create(edificio_max, false)
			tag_edificio_fabrica_drones[id_fabrica_de_drones] = true
			tag_edificio_fabrica_drones[id_fabrica_de_drones_grande] = true
		#endregion
		#region edificio_taladro
			tag_edificio_taladro = array_create(edificio_max, false)
			tag_edificio_taladro[id_taladro] = true
			tag_edificio_taladro[id_taladro_electrico] = true
			tag_edificio_taladro[id_taladro_de_explosion] = true
		#endregion
		#region edificio_taladro_continuo
			tag_edificio_taladro_continuo = array_create(edificio_max, false)
			tag_edificio_taladro_continuo[id_taladro] = true
			tag_edificio_taladro_continuo[id_taladro_electrico] = true
		#endregion
		#region edificio_taladro_pesado
			tag_edificio_taladro_pesado = array_create(edificio_max, false)
			tag_edificio_taladro_pesado[id_taladro_electrico] = true
			tag_edificio_taladro_pesado[id_taladro_de_explosion] = true
		#endregion
		#region edificio_requiere_terreno
			tag_edificio_requiere_terreno = array_create(edificio_max, false)
			tag_edificio_requiere_terreno[id_bomba_hidraulica] = true
			tag_edificio_requiere_terreno[id_bomba_de_evaporacion] = true
			tag_edificio_requiere_terreno[id_generador_geotermico] = true
		#endregion
		#region edificio_cinta_veloz
			tag_edificio_cinta_veloz = array_create(edificio_max, false)
			tag_edificio_cinta_veloz[id_cinta_rapida] = true
			tag_edificio_cinta_veloz[id_cinta_rapida_reforzada] = true
		#endregion
		#region edificio_entrega_drones
			tag_edificio_entrega_drones = array_create(edificio_max, false)
			tag_edificio_entrega_drones[id_fabrica_de_drones] = true
			tag_edificio_entrega_drones[id_cinta_grande] = true
		#endregion
		#region edificio_menu_al_construir
			tag_edificio_menu_al_construir = array_create(edificio_max, false)
			tag_edificio_menu_al_construir[id_planta_quimica] = true
			tag_edificio_menu_al_construir[id_fabrica_de_drones] = true
			tag_edificio_menu_al_construir[id_silo_de_misiles] = true
			tag_edificio_menu_al_construir[id_fabrica_de_drones_grande] = true
		#endregion
		#region edificio_borde_ampliado
			tag_edificio_borde_ampliado = array_create(edificio_max, false)
			tag_edificio_borde_ampliado[id_taladro_de_explosion] = true
			tag_edificio_borde_ampliado[id_deposito] = true
		#endregion
		#region edificio_mira_alrededor
			tag_edificio_mira_alrededor = array_create(edificio_max, false)
			tag_edificio_mira_alrededor[id_fabrica_de_drones] = true
			tag_edificio_mira_alrededor[id_ensambladora] = true
			tag_edificio_mira_alrededor[id_planta_de_reciclaje] = true
			tag_edificio_mira_alrededor[id_fabrica_de_drones_grande] = true
			tag_edificio_mira_alrededor[id_cinta_grande] = true
		#endregion
		#region edificio_arrastre
			tag_edificio_arrastre = array_create(edificio_max, false)
			tag_edificio_arrastre[id_tuberia] = true
			tag_edificio_arrastre[id_muro] = true
		#endregion
		#region edificio_invertible
			tag_edificio_invertible = array_create(edificio_max, false)
			tag_edificio_invertible[id_selector] = true
			tag_edificio_invertible[id_overflow] = true
		#endregion
		#region edificio_elige_recurso
			tag_edificio_elige_recurso = array_create(edificio_max, false)
			tag_edificio_elige_recurso[id_selector] = true
			tag_edificio_elige_recurso[id_recurso_infinito] = true
		#endregion
		#region edificio_con_modo
			tag_edificio_con_modo = array_create(edificio_max, false)
			tag_edificio_con_modo[id_selector] = true
			tag_edificio_con_modo[id_overflow] = true
			tag_edificio_con_modo[id_planta_de_reciclaje] = true
		#endregion
		#region edificio_con_seleccion
			tag_edificio_con_seleccion = array_create(edificio_max, false)
			tag_edificio_con_seleccion[id_selector] = true
			tag_edificio_con_seleccion[id_recurso_infinito] = true
			tag_edificio_con_seleccion[id_planta_de_reciclaje] = true
			tag_edificio_con_seleccion[id_antena] = true
		#endregion
		#region edificio_menu_propio
			tag_edificio_menu_propio = array_create(edificio_max, false)
			tag_edificio_menu_propio[id_procesador] = true
			tag_edificio_menu_propio[id_memoria] = true
			tag_edificio_menu_propio[id_deposito] = true
		#endregion
		#region edificio_escribible
			tag_edificio_escribible = array_create(edificio_max, false)
			tag_edificio_escribible[id_mensaje] = true
			tag_edificio_escribible[id_procesador] = true
			tag_edificio_escribible[id_memoria] = true
			tag_edificio_escribible[id_antena] = true
		#endregion
	#endregion
	#region edificio_defensa
		edificio_defensa = array_create(edificio_max, 0)
		edificio_defensa[id_nucleo] = -4
		edificio_defensa[id_torre_basica] = 1
		edificio_defensa[id_lanzallamas] = 2
		edificio_defensa[id_rifle] = 3
		edificio_defensa[id_onda_de_choque] = 3
		edificio_defensa[id_laser] = 4
		edificio_defensa[id_mortero] = 5
		edificio_defensa[id_fabrica_de_concreto] = -1
		edificio_defensa[id_horno_de_lava] = -1
		edificio_defensa[id_horno_electrico] = -1
		edificio_defensa[id_ensambladora] = -2
		edificio_defensa[id_planta_quimica] = -2
		edificio_defensa[id_refineria_de_petroleo] = -2
		edificio_defensa[id_refineria_de_metales] = -2
		edificio_defensa[id_planta_de_enriquecimiento] = -2
		edificio_defensa[id_fabrica_de_drones] = -2
		edificio_defensa[id_fabrica_de_drones_grande] = -3
		edificio_defensa[id_generador] = -0.5
		edificio_defensa[id_panel_solar] = -0.5
		edificio_defensa[id_turbina] = -1
		edificio_defensa[id_generador_geotermico] = -1
		edificio_defensa[id_planta_nuclear] = -4
	#endregion
	#region Tags de módulos
		#region modulo_cadencia
			tag_modulo_cadencia = array_create(edificio_max, false)
			tag_modulo_cadencia[id_torre_basica] = true
			tag_modulo_cadencia[id_rifle] = true
			tag_modulo_cadencia[id_mortero] = true
		#endregion
		#region modulo_electricidad
			tag_modulo_electricidad = array_create(edificio_max, false)
			tag_modulo_electricidad[id_ensambladora] = true
			tag_modulo_electricidad[id_perforadora_de_petroleo] = true
			tag_modulo_electricidad[id_refineria_de_petroleo] = true
		#endregion
		#region modulo_liquido
			tag_modulo_liquido = array_create(edificio_max, false)
			tag_modulo_liquido[id_fabrica_de_concreto] = true
			tag_modulo_liquido[id_generador_geotermico] = true
			tag_modulo_liquido[id_turbina] = true
		#endregion
		#region modulo_produccion
			tag_modulo_produccion = array_create(edificio_max, false)
			tag_modulo_produccion[id_fabrica_de_drones] = true
			tag_modulo_produccion[id_fabrica_de_drones_grande] = true
			tag_modulo_produccion[id_planta_de_reciclaje] = true
			tag_modulo_produccion[id_planta_de_enriquecimiento] = true
			tag_modulo_produccion[id_planta_quimica] = true
			tag_modulo_produccion[id_refineria_de_metales] = true
			tag_modulo_produccion[id_triturador] = true
		#endregion
	#endregion
	#region Tags de objetivos de misión
		#region mision_continuar
			tag_mision_continuar = array_create(array_length(objetivos_nombre), false)
			tag_mision_continuar[idm_sin_objetivo] = true
			tag_mision_continuar[idm_cargar_edificio] = true
		#endregion
		#region mision_recurso
			tag_mision_recurso = array_create(array_length(objetivos_nombre), false)
			tag_mision_recurso[idm_conseguir] = true
			tag_mision_recurso[idm_tener_acumulado] = true
		#endregion
		#region mision_edificio
			tag_mision_edificio = array_create(array_length(objetivos_nombre), false)
			tag_mision_edificio[idm_construir] = true
			tag_mision_edificio[idm_tener_construido] = true
			tag_mision_edificio[idm_cargar_edificio] = true
			tag_mision_edificio[idm_destruir_edificio] = true
		#endregion
		#region mision_construir
			tag_mision_construir = array_create(array_length(objetivos_nombre), false)
			tag_mision_construir[idm_construir] = true
			tag_mision_construir[idm_tener_construido] = true
		#endregion
		#region mision_sin_nombre
			tag_mision_sin_nombre = array_create(array_length(objetivos_nombre), false)
			tag_mision_sin_nombre[idm_sin_objetivo] = true
			tag_mision_sin_nombre[idm_apretar_ADWS] = true
		#endregion
		#region mision_sin_cantidad
			tag_mision_sin_cantidad = array_create(array_length(objetivos_nombre), false)
			tag_mision_sin_cantidad[idm_sin_objetivo] = true
			tag_mision_sin_cantidad[idm_apretar_ADWS] = true
			tag_mision_sin_cantidad[idm_cargar_edificio] = true
		#endregion
	#endregion
	#region Tags de instrucciones del editor
		#region instruccion_sin_terreno
			tag_instruccion_sin_terreno = array_create(EDITOR_INSTRUCCION_CIERRE + 1, false)
			tag_instruccion_sin_terreno[EDITOR_INSTRUCCION_SCCR] = true
			tag_instruccion_sin_terreno[EDITOR_INSTRUCCION_RELLENAR] = true
			tag_instruccion_sin_terreno[EDITOR_INSTRUCCION_NUCLEO] = true
			tag_instruccion_sin_terreno[EDITOR_INSTRUCCION_APERTURA] = true
		#endregion
	#endregion
	#region Otros arreglos
		edificio_costo_paso = array_create(edificio_max, 1)
		for(a = 0; a < edificio_max; a++)
			edificio_costo_paso[a] = 1 + ceil(edificio_vida[a] / CAMPO_VIDA_POR_PASO)
		fabrica_de_drones_array = [idd_mula, idd_kamikaze, idd_arana, idd_barco]
		fabrica_de_drones_grande_array = [idd_tanque, idd_titan, idd_reparador, idd_helicoptero, idd_bombardero, idd_reconstructor, idd_minero, idd_destructor]
	#endregion
#endregion
//Inputs y outputs de fábrica de drones y planta de reciclaje
for(a = 0; a < dron_max; a++){
	c = 0
	for(b = array_length(dron_precio_id[a]) - 1; b >= 0; b--)
		c += dron_precio_num[a, b]
	edificio_carga_max[id_fabrica_de_drones] = max(edificio_carga_max[id_fabrica_de_drones], 2 * c)
	edificio_carga_max[id_fabrica_de_drones_grande] = edificio_carga_max[id_fabrica_de_drones]
	edificio_carga_max[id_planta_de_reciclaje] = edificio_carga_max[id_fabrica_de_drones]
}
//Valor absoluto edificios
edificios_activos = array_create(edificio_max)
edificios_cargando = array_create(0, null_edificio)
for(a = 0; a < edificio_max; a++){
	edificios_activos[a] = array_create(0, null_edificio)
	edificio_precio[a] = 0
	if tag_edificio_construible[a]{
		len_2 = array_length(edificio_precio_id[a])
		for(b = 0; b < len_2; b++)
			edificio_precio[a] += edificio_precio_num[a, b] * (1 + recurso_tier[edificio_precio_id[a, b]])
	}
}
equipo_precio_num = array_create(EQUIPOS, edificio_precio_num)
equipo_dron_precio_num = array_create(EQUIPOS, dron_precio_num)
equipo_tecnologia_precio = array_create(EQUIPOS, 1)
size_fx = [fx_construir_1, fx_construir_2, fx_construir_3, fx_construir_4, spr_hexagono_5]
misiles_nombre = ["Misil de Crucero", "Misil de Racimo", "Misil Nuclear"]
misiles_precio_id = [[idr_acero, idr_explosivo], [idr_acero, idr_explosivo, idr_electronicos], [idr_acero, idr_explosivo, idr_electronicos, idr_uranio_enriquecido]]
misiles_precio_num = [[30, 10], [60, 30, 5], [120, 80, 20, 40]]
misiles_petroleo = [500, 1000, 4000]
misiles_tiempo = [200, 300, 1200]
misiles_humo = [160, 140, 300]
misiles_max = array_length(misiles_nombre)
misiles_descripcion = array_create(misiles_max, "")
misil_set_target = null_edificio
for(a = array_length(misiles_nombre) - 1; a >= 0; a--){
	c = 0
	for(b = array_length(misiles_precio_id[a]) - 1; b >= 0; b--)
		c += misiles_precio_num[a, b]
	edificio_carga_max[id_silo_de_misiles] = max(edificio_carga_max[id_silo_de_misiles], c)
}
modulo_precio_id = [[idr_modulos], [idr_modulos, idr_vidrio], [idr_modulos, idr_electronicos], [idr_modulos, idr_electronicos, idr_uranio_bruto], [idr_modulos, idr_electronicos, idr_plastico, idr_uranio_bruto]]
modulo_precio_num = [[1], [2, 2], [3, 5], [5, 5, 10], [20, 25, 40, 100]]
modulo_edificios = [[id_taladro, id_torre_basica, id_bomba_hidraulica],
	[id_rifle, id_lanzallamas, id_ensambladora, id_generador_geotermico, id_planta_desalinizadora, id_torre_reparadora, id_triturador, id_turbina],
	[id_taladro_electrico, id_laser, id_mortero, id_fabrica_de_concreto, id_perforadora_de_petroleo, id_planta_de_reciclaje, id_planta_quimica, id_refineria_de_metales],
	[id_onda_de_choque, id_fabrica_de_drones, id_fabrica_de_drones_grande, id_planta_de_enriquecimiento, id_planta_nuclear, id_refineria_de_petroleo, id_taladro_de_explosion],
	[id_nucleo]]
edificio_modulo_tier = array_create(edificio_max, -1)
len_2 = array_length(modulo_edificios)
for(a = 0; a < len_2; a++){
	len_3 = array_length(modulo_edificios[a])
	for(b = 0; b < len_3; b++)
		edificio_modulo_tier[modulo_edificios[a, b]] = a
}
edificios_jugador = array_create(EQUIPOS)
edificios_jugador_index = array_create(EQUIPOS)
for(a = 0; a < EQUIPOS; a++){
	edificios_jugador[a] = array_create(0, null_edificio)
	edificios_jugador_index[a] = array_create(edificio_max, array_create(0, null_edificio))
	for(b = 0; b < edificio_max; b++)
		array_set(edificios_jugador_index[a], b, array_create(0, null_edificio))
}
edificios_salida_drones = array_create(0, null_edificio)
frecuencia_max = 101
frecuencias = array_create(frecuencia_max, 0)
edi_sort = ordenar_nombres(edificio_nombre, edificio_max)
dron_sort = ordenar_nombres(dron_nombre, dron_max)
#region Caminos
	#region Camino 0
		camino_0 = array_create(64, spr_camino_diagonal)
		camino_0[2] = spr_camino_0_in_2
		camino_0[4] = spr_camino_0_in_4
		camino_0[6] = spr_camino_0_in_6
		camino_0[16] = spr_camino_0_in_16
		camino_0[18] = spr_camino_0_in_18
		camino_0[20] = spr_camino_0_in_20
		camino_0[22] = spr_camino_0_in_22
		camino_0[32] = spr_camino_0_in_32
		camino_0[34] = spr_camino_0_in_34
		camino_0[36] = spr_camino_0_in_36
		camino_0[38] = spr_camino_0_in_38
		camino_0[48] = spr_camino_0_in_48
		camino_0[50] = spr_camino_0_in_50
		camino_0[52] = spr_camino_0_in_52
		camino_0[54] = spr_camino_0_in_54
	#endregion
	#region Camino 1
		camino_1 = array_create(64, spr_camino)
		camino_1[1] = spr_camino_1_in_1
		camino_1[4] = spr_camino_1_in_4
		camino_1[5] = spr_camino_1_in_5
		camino_1[8] = spr_camino_1_in_8
		camino_1[9] = spr_camino_1_in_9
		camino_1[12] = spr_camino_1_in_12
		camino_1[13] = spr_camino_1_in_13
		camino_1[32] = spr_camino_1_in_32
		camino_1[33] = spr_camino_1_in_33
		camino_1[36] = spr_camino_1_in_36
		camino_1[37] = spr_camino_1_in_37
		camino_1[40] = spr_camino_1_in_40
		camino_1[41] = spr_camino_1_in_41
		camino_1[44] = spr_camino_1_in_44
		camino_1[45] = spr_camino_1_in_45
	#endregion
	#region Camino 2
		camino_2 = array_create(64, spr_camino_2_in)
		camino_2[1] = spr_camino_2_in_1
		camino_2[2] = spr_camino_2_in_2
		camino_2[3] = spr_camino_2_in_3
		camino_2[8] = spr_camino_2_in_8
		camino_2[9] = spr_camino_2_in_9
		camino_2[10] = spr_camino_2_in_10
		camino_2[11] = spr_camino_2_in_11
		camino_2[16] = spr_camino_2_in_16
		camino_2[17] = spr_camino_2_in_17
		camino_2[18] = spr_camino_2_in_18
		camino_2[19] = spr_camino_2_in_19
		camino_2[24] = spr_camino_2_in_24
		camino_2[25] = spr_camino_2_in_25
		camino_2[26] = spr_camino_2_in_26
		camino_2[27] = spr_camino_2_in_27
	#endregion
	#region Camino 3
		camino_3 = array_create(64, spr_camino_3_in)
		camino_3[2] = spr_camino_3_in_2
		camino_3[4] = spr_camino_3_in_4
		camino_3[6] = spr_camino_3_in_6
		camino_3[16] = spr_camino_3_in_16
		camino_3[18] = spr_camino_3_in_18
		camino_3[20] = spr_camino_3_in_20
		camino_3[22] = spr_camino_3_in_22
		camino_3[32] = spr_camino_3_in_32
		camino_3[34] = spr_camino_3_in_34
		camino_3[36] = spr_camino_3_in_36
		camino_3[38] = spr_camino_3_in_38
		camino_3[48] = spr_camino_3_in_48
		camino_3[50] = spr_camino_3_in_50
		camino_3[52] = spr_camino_3_in_52
		camino_3[54] = spr_camino_3_in_54
	#endregion
	#region Camino 4
		camino_4 = array_create(64, spr_camino_4_in)
		camino_4[1] = spr_camino_4_in_1
		camino_4[4] = spr_camino_4_in_4
		camino_4[5] = spr_camino_4_in_5
		camino_4[8] = spr_camino_4_in_8
		camino_4[9] = spr_camino_4_in_9
		camino_4[12] = spr_camino_4_in_12
		camino_4[13] = spr_camino_4_in_13
		camino_4[32] = spr_camino_4_in_32
		camino_4[33] = spr_camino_4_in_33
		camino_4[36] = spr_camino_4_in_36
		camino_4[37] = spr_camino_4_in_37
		camino_4[40] = spr_camino_4_in_40
		camino_4[41] = spr_camino_4_in_41
		camino_4[44] = spr_camino_4_in_44
		camino_4[45] = spr_camino_4_in_45
	#endregion
	#region Camino 5
		camino_5 = array_create(64, spr_camino_5_in)
		camino_5[1] = spr_camino_5_in_1
		camino_5[2] = spr_camino_5_in_2
		camino_5[3] = spr_camino_5_in_3
		camino_5[8] = spr_camino_5_in_8
		camino_5[9] = spr_camino_5_in_9
		camino_5[10] = spr_camino_5_in_10
		camino_5[11] = spr_camino_5_in_11
		camino_5[16] = spr_camino_5_in_16
		camino_5[17] = spr_camino_5_in_17
		camino_5[18] = spr_camino_5_in_18
		camino_5[19] = spr_camino_5_in_19
		camino_5[24] = spr_camino_5_in_24
		camino_5[25] = spr_camino_5_in_25
		camino_5[26] = spr_camino_5_in_26
		camino_5[27] = spr_camino_5_in_27
	#endregion
	camino_general = [camino_0, camino_1, camino_2, camino_3, camino_4, camino_5]
#endregion
#region Olas
	olas = [spr_agua_salada, spr_olas_1, spr_olas_2, spr_olas_3, spr_olas_4, spr_olas_5, spr_olas_6, spr_olas_7,
			spr_olas_8, spr_olas_9, spr_olas_10, spr_olas_11, spr_olas_12, spr_olas_13, spr_olas_14, spr_olas_15,
			spr_olas_16, spr_olas_17, spr_olas_18, spr_olas_19, spr_olas_20, spr_olas_21, spr_olas_22, spr_olas_23,
			spr_olas_24, spr_olas_25, spr_olas_26, spr_olas_27, spr_olas_28, spr_olas_29, spr_olas_30, spr_olas_31,
			spr_olas_32, spr_olas_33, spr_olas_34, spr_olas_35, spr_olas_36, spr_olas_37, spr_olas_38, spr_olas_39,
			spr_olas_40, spr_olas_41, spr_olas_42, spr_olas_43, spr_olas_44, spr_olas_45, spr_olas_46, spr_olas_47,
			spr_olas_48, spr_olas_49, spr_olas_50, spr_olas_51, spr_olas_52, spr_olas_53, spr_olas_54, spr_olas_55,
			spr_olas_56, spr_olas_57, spr_olas_58, spr_olas_59, spr_olas_60, spr_olas_61, spr_olas_62, spr_olas_63]
#endregion
#region Tecnologia
	tecnologia_prev = array_create(edificio_max)
	tecnologia_next = array_create(edificio_max)
	tecnologia_precio_id = array_create(edificio_max)
	tecnologia_precio_num = array_create(edificio_max)
	tecnologia_campanna_num = array_create(edificio_max)
	tecnologia_mision = array_create(edificio_max, 0)
	edificios_index = array_create(edificio_max)
	for(a = 0; a < edificio_max; a++){
		tecnologia_prev[a] = array_create(0, 0)
		tecnologia_next[a] = array_create(0, 0)
		tecnologia_campanna_num[a] = array_create(0, 0)
		edificios_index[a] = array_create(0, null_edificio)
	}
	function def_tecnologia(edificio = 0, mision = 0){
		var len = 0, a = 0, temp_edificio = 0
		tecnologia_precio_id[edificio] = array_create(0, 0)
		tecnologia_precio_num[edificio] = array_create(0, 0)
		tecnologia_mision[edificio] = mision
		len = array_length(edificio_precio_id[edificio])
		for(a = 0; a < len; a++){
			array_push(tecnologia_precio_id[edificio], edificio_precio_id[edificio, a])
			array_push(tecnologia_precio_num[edificio], 5 + edificio_precio_num[edificio, a])
			array_push(tecnologia_campanna_num[edificio], ceil(edificio_precio_num[edificio, a] / 10))
		}
		for(a = 2; a < argument_count; a++){
			temp_edificio = real(argument[a])
			array_push(tecnologia_prev[edificio], temp_edificio)
			array_push(tecnologia_next[temp_edificio], edificio)
		}
	}
	def_tecnologia(id_enrutador, 0, id_cinta_transportadora)
	def_tecnologia(id_selector, 1, id_enrutador)
	def_tecnologia(id_overflow, 1, id_enrutador)
	def_tecnologia(id_tunel, 1, id_enrutador, id_cruce)
	def_tecnologia(id_horno, 1, id_taladro)
	def_tecnologia(id_generador, 2, id_horno)
	def_tecnologia(id_taladro_electrico, 2, id_generador)
	def_tecnologia(id_triturador, 3, id_taladro_electrico)
	def_tecnologia(id_cable, 2, id_generador)
	def_tecnologia(id_bateria, 4, id_planta_quimica)
	def_tecnologia(id_panel_solar, 4, id_generador, id_ensambladora)
	def_tecnologia(id_bomba_hidraulica, 3, id_bomba_de_evaporacion, id_generador)
	def_tecnologia(id_tuberia, 3, id_bomba_de_evaporacion)
	def_tecnologia(id_cinta_rapida, 1, id_cinta_transportadora)
	def_tecnologia(id_rifle, 1, id_torre_basica)
	def_tecnologia(id_lanzallamas, 2, id_rifle)
	def_tecnologia(id_planta_quimica, 4, id_horno, id_bomba_hidraulica, id_triturador)
	def_tecnologia(id_laser, 5, id_rifle, id_refineria_de_metales)
	def_tecnologia(id_deposito, 3, id_tuberia)
	def_tecnologia(id_turbina, 3, id_generador, id_bomba_hidraulica)
	def_tecnologia(id_refineria_de_metales, 5, id_planta_quimica)
	def_tecnologia(id_fabrica_de_drones, 5, id_generador)
	def_tecnologia(id_bomba_de_evaporacion, 3, id_horno)
	def_tecnologia(id_horno_de_lava, 5, id_horno, id_bomba_hidraulica, id_fabrica_de_concreto)
	def_tecnologia(id_generador_geotermico, 5, id_horno_de_lava, id_turbina)
	def_tecnologia(id_taladro_de_explosion, 5, id_taladro_electrico, id_planta_quimica)
	def_tecnologia(id_muro, 3, id_rifle, id_fabrica_de_concreto)
	def_tecnologia(id_puerto_de_carga, 5, id_fabrica_de_drones)
	def_tecnologia(id_ensambladora, 4, id_refineria_de_petroleo, id_planta_quimica)
	def_tecnologia(id_planta_nuclear, 5, id_horno_de_lava, id_taladro_de_explosion, id_refineria_de_metales)
	def_tecnologia(id_torre_de_alta_tension, 5, id_cable, id_refineria_de_metales)
	def_tecnologia(id_perforadora_de_petroleo, 5, id_bomba_hidraulica, id_fabrica_de_concreto)
	def_tecnologia(id_mortero, 5, id_rifle, id_planta_quimica, id_fabrica_de_concreto)
	def_tecnologia(id_procesador, 5, id_refineria_de_petroleo, id_ensambladora, id_refineria_de_metales)
	def_tecnologia(id_mensaje, 5, id_procesador)
	def_tecnologia(id_memoria, 5, id_procesador)
	def_tecnologia(id_torre_reparadora, 2, id_torre_basica, id_generador)
	def_tecnologia(id_tuberia_subterranea, 3, id_tuberia)
	def_tecnologia(id_onda_de_choque, 5, id_laser, id_bateria)
	def_tecnologia(id_muro_reforzado, 5, id_muro)
	def_tecnologia(id_silo_de_misiles, 5, id_planta_nuclear, id_procesador, id_mortero, id_fabrica_de_drones)
	def_tecnologia(id_planta_de_enriquecimiento, 5, id_planta_nuclear, id_planta_de_reciclaje)
	def_tecnologia(id_almacen, 1, id_cinta_rapida)
	def_tecnologia(id_fabrica_de_concreto, 3, id_horno, id_bomba_hidraulica)
	def_tecnologia(id_pantalla, 5, id_procesador)
	def_tecnologia(id_refineria_de_petroleo, 4, id_fabrica_de_concreto)
	def_tecnologia(id_planta_de_reciclaje, 5, id_refineria_de_metales, id_horno_de_lava)
	def_tecnologia(id_planta_desalinizadora, 5, id_bomba_hidraulica)
	def_tecnologia(id_extractor_atmosferico, 5, id_bomba_hidraulica, id_turbina, id_ensambladora)
	def_tecnologia(id_modulo, 5, id_procesador)
	def_tecnologia(id_fabrica_de_lubricante, 4, id_planta_quimica, id_refineria_de_petroleo)
	def_tecnologia(id_antena, 5, id_procesador)
	def_tecnologia(id_horno_electrico, 5, id_horno, id_ensambladora)
	array_set(tecnologia_precio_id, id_modulo, [idr_electronicos, idr_plastico,  idr_bateria])
	array_set(tecnologia_precio_num, id_modulo, [20, 20, 20])
	def_tecnologia(id_fabrica_de_drones_grande, 5, id_fabrica_de_drones, id_procesador)
	def_tecnologia(id_cinta_grande, 5, id_cinta_rapida, id_fabrica_de_drones)
	def_tecnologia(id_mina, 5, id_rifle, id_planta_quimica)
	def_tecnologia(id_cinta_rapida_reforzada, 1, id_cinta_rapida)
	#region IA
		#region Saltos de cable
			ia_cable_saltos = [array_create(0, 0), array_create(0, 0)]
			ia_cable_largo = 0
			for(p = 0; p < 2; p++){
				_base = abtoxy(4, 8 + p)
				for(i = -3; i <= 3; i++)
					for(j = -7; j <= 7; j++){
						_xy = abtoxy(4 + i, 8 + p + j)
						d = point_distance(_base[0], _base[1], _xy[0], _xy[1])
						if d = 0 or d > CABLE_RANGE
							continue
						array_push(ia_cable_saltos[p], i, j)
						ia_cable_largo = max(ia_cable_largo, d)
					}
			}
		#endregion
		#region Contactos de taladro
			ia_contactos_celda = [array_create(0, 0), array_create(0, 0)]
			for(q = 0; q < 2; q++)
				for(t = 0; t < 2; t++){
					v = GET_ARROUND[q, t][edificio_size[id_taladro] - 1]
					len_2 = array_length(v)
					for(i = 0; i < len_2; i += 2)
						array_push(ia_contactos_celda[(q + v[i + 1]) & 1], [((100 - v[i + 1]) * 100 - v[i] + 50) * 2 + t, -v[i], -v[i + 1], t])
				}
			for(q = 0; q < 2; q++)
				array_sort(ia_contactos_celda[q], ia_comparar)
		#endregion
		#region Árbol de necesidades
			ia_tacticas = [id_taladro, id_taladro_electrico, id_horno, id_triturador, id_fabrica_de_concreto, id_refineria_de_petroleo, id_planta_quimica, id_ensambladora, id_taladro_de_explosion, id_cable, id_generador, id_turbina, id_tuberia, id_tuberia_subterranea, id_bomba_de_evaporacion, id_bomba_hidraulica, id_planta_desalinizadora, id_torre_basica, id_rifle, id_laser, id_torre_de_alta_tension, id_fabrica_de_drones]
			ia_consumo = array_create(edificio_max, 0)
			array_copy(ia_consumo, 0, edificio_energia_consumo, 0, edificio_max)
			ia_consumo[id_laser] *= IA_LASER_CONSUMO
			ia_consumo[id_silo_de_misiles] *= IA_SILO_CONSUMO
			ia_consumo[id_planta_quimica] = 80
			ia_ejercito = [[idd_mula], [idd_tanque, idd_arana, idd_barco], [idd_helicoptero, idd_kamikaze]]
			ia_para_mulas = array_concat(dron_precio_id[idd_mula], edificio_precio_id[id_puerto_de_carga])
			ia_opcionales = [idr_sal, idr_alumina]
			ia_potencia = array_create(rss_max, array_create(0, array_create(2, 0)))
			ia_potencia[idr_sal] = [[id_refineria_de_petroleo, -1], [id_planta_quimica, -1], [id_horno, idr_arena], [id_horno_de_lava, idr_arena], [id_horno_electrico, idr_arena]]
			ia_potencia[idr_alumina] = [[id_taladro_electrico, -1]]
			ia_transformaciones = array_create(edificio_max, undefined)
			ia_transformaciones[id_horno] = [[idr_cobre, idr_bronce], [idr_hierro, idr_acero], [idr_arena, idr_vidrio], [idr_alumina, idr_aluminio]]
			ia_transformaciones[id_horno_de_lava] = ia_transformaciones[id_horno]
			ia_transformaciones[id_horno_electrico] = ia_transformaciones[id_horno]
			ia_transformaciones[id_triturador] = triturador_receta
			ia_transformaciones[id_planta_quimica] = [[idr_compuesto_incendiario, idr_explosivo], [idr_cobre, idr_bateria]]
			ia_transformaciones[id_refineria_de_metales] = [[idr_arena_cuprica, idr_cobre], [idr_arena_ferrica, idr_hierro], [idr_uranio_bruto, idr_uranio_enriquecido]]
			ia_arbol = array_create(0, null_nodo)
			ia_nodos = array_create(edificio_max, undefined)
			for(_grupo = IA_GRUPO_EXTRACCION; _grupo <= IA_GRUPO_DEFENSA; _grupo++){
				len_2 = array_length(categoria_edificios[_grupo])
				for(j = 0; j < len_2; j++){
					index = categoria_edificios[_grupo, j]
					#region Crear nodo
						n = {
							index : index,
							grupo : _grupo,
							tactica : array_contains(ia_tacticas, index),
							construir_id : edificio_precio_id[index],
							construir_num : edificio_precio_num[index],
							previo : tecnologia_prev[index],
							energia : edificio_energia_consumo[index],
							alcance : edificio_alcance[index],
							liquido : -1,
							liquido_num : 0,
							sale_liquidos : array_create(0, 0),
							procesos : array_create(0, null_proceso)}
						_liquidos = edificio_flujo_liquido[index]
						_entra = array_create(0, array_create(0, 0))
						_combustible = array_create(0, 0)
						_sale = index = id_refineria_de_petroleo ? array_create(1, idr_plastico) : edificio_output_id[index]
						if edificio_flujo_2_consumo[index] < 0 and array_length(_liquidos) > 1{
							n.liquido = _liquidos[0]
							n.liquido_num = edificio_flujo_consumo[index]
							n.sale_liquidos = [_liquidos[1]]
						}
						else if edificio_flujo_consumo[index] < 0{
							n.liquido_num = edificio_flujo_consumo[index]
							if array_length(_liquidos) > 0
								n.sale_liquidos = _liquidos
							else
								for(i = 0; i < terreno_max; i++)
									if tag_terreno_liquido[i] >= 0 and not array_contains(n.sale_liquidos, tag_terreno_liquido[i])
										array_push(n.sale_liquidos, tag_terreno_liquido[i])
						}
						else if edificio_flujo_consumo[index] > 0 and array_length(_liquidos) > 0 and not array_contains(_liquidos, idl_lubricante){
							n.liquido = _liquidos[0]
							n.liquido_num = edificio_flujo_consumo[index]
						}
						len_3 = array_length(edificio_input_id[index])
						if index = id_planta_quimica
							n.sale_liquidos = [idl_acido]
						for(i = 0; i < len_3; i++){
							_insumo = edificio_input_id[index, i]
							if index = id_bomba_hidraulica or array_contains(ia_opcionales, _insumo)
								continue
							array_push((recurso_combustion[_insumo] > 0 and _grupo = IA_GRUPO_INDUSTRIA and n.energia = 0) ? _combustible : _entra, _insumo)
						}
						if _grupo = IA_GRUPO_INDUSTRIA{
							if is_undefined(ia_transformaciones[index])
								array_push(n.procesos, {usa : ia_agrupar_entradas(_entra), da : _sale, modo : -1, liquido : n.liquido})
							else{
								if index = id_planta_quimica
									array_push(n.procesos, {usa : [[idr_azufre]], da : array_create(0, 0), modo : 0, liquido : -1})
								len_3 = array_length(ia_transformaciones[index])
								for(i = 0; i < len_3; i++){
									_transformacion = ia_transformaciones[index][i]
									array_push(n.procesos, {usa : ia_agrupar_entradas([_transformacion[0]]), da : [_transformacion[1]], modo : (index = id_planta_quimica) ? i + 1 : -1, liquido : (index = id_planta_quimica) ? idl_acido : n.liquido})
								}
							}
							if array_length(_combustible) > 0{
								len_3 = array_length(n.procesos)
								for(i = 0; i < len_3; i++)
									array_push(n.procesos[i].usa, _combustible)
							}
							if index = id_refineria_de_petroleo
								array_push(n.procesos, {usa : array_create(0, array_create(0, 0)), da : [idr_compuesto_incendiario], modo : -1, liquido : n.liquido})
						}
						else if _grupo = IA_GRUPO_EXTRACCION{
							len_3 = array_length(_sale)
							for(i = 0; i < len_3; i++)
								array_push(n.procesos, {usa : (array_length(_entra) > 0) ? [_entra] : array_create(0, array_create(0, 0)), da : [_sale[i]], modo : -1, liquido : n.liquido})
						}
						else if array_length(_entra) > 0 or array_length(n.sale_liquidos) > 0 or n.energia < 0
							array_push(n.procesos, {usa : (array_length(_entra) > 0) ? [_entra] : array_create(0, array_create(0, 0)), da : _sale, modo : -1, liquido : n.liquido})
					#endregion
					ia_nodos[index] = n
					array_push(ia_arbol, n)
				}
			}
			#region Medir etapas
				ia_etapa_rss = array_create(rss_max, infinity)
				ia_etapa_liquido = array_create(liquido_max, infinity)
				ia_productor = array_create(rss_max, undefined)
				ia_etapa_rss[idr_cobre] = 0
				while _cambio{
					_cambio = false
					len_2 = array_length(ia_arbol)
					for(i = 0; i < len_2; i++){
						n = ia_arbol[i]
						if not n.tactica
							continue
						len_3 = array_length(n.procesos)
						for(j = 0; j < len_3; j++){
							_proceso = n.procesos[j]
							e = (_proceso.liquido >= 0) ? ia_etapa_liquido[_proceso.liquido] : 0
							len_4 = array_length(n.construir_id)
							for(k = 0; k < len_4; k++)
								e = max(e, ia_etapa_rss[n.construir_id[k]])
							len_4 = array_length(_proceso.usa)
							for(k = 0; k < len_4; k++){
								m = infinity
								len_5 = array_length(_proceso.usa[k])
								for(u = 0; u < len_5; u++)
									m = min(m, ia_etapa_rss[_proceso.usa[k][u]])
								e = max(e, m)
							}
							if is_infinity(e)
								continue
							e += (n.grupo = IA_GRUPO_INDUSTRIA) + ((_proceso.liquido >= 0) ? 0.5 : 0)
							len_4 = array_length(_proceso.da)
							for(k = 0; k < len_4; k++)
								if e < ia_etapa_rss[_proceso.da[k]] or (e = ia_etapa_rss[_proceso.da[k]] and is_undefined(ia_productor[_proceso.da[k]])){
									ia_etapa_rss[_proceso.da[k]] = e
									ia_productor[_proceso.da[k]] = {nodo : n, proceso : _proceso}
									_cambio = true
								}
							len_4 = array_length(n.sale_liquidos)
							for(k = 0; k < len_4; k++)
								if e < ia_etapa_liquido[n.sale_liquidos[k]]{
									ia_etapa_liquido[n.sale_liquidos[k]] = e
									_cambio = true
								}
						}
					}
				}
			#endregion
		#endregion
		#region Procesos
			ia_procesos = array_create(0, array_create(0, array_create(2, 0)))
			for(i = 0; i < rss_max; i++)
				array_push(ia_procesos, array_create(0, array_create(2, 0)))
			len_2 = array_length(ia_arbol)
			for(i = 0; i < len_2; i++){
				n = ia_arbol[i]
				if not n.tactica or n.grupo != IA_GRUPO_INDUSTRIA or n.liquido >= 0
					continue
				len_3 = array_length(n.procesos)
				for(j = 0; j < len_3; j++){
					_proceso = n.procesos[j]
					if array_length(_proceso.usa) != 1 or is_undefined(ia_productor[_proceso.usa[0][0]])
						continue
					len_4 = array_length(_proceso.da)
					for(k = 0; k < len_4; k++)
						array_push(ia_procesos[_proceso.da[k]], [_proceso.usa[0][0], n.index])
				}
			}
		#endregion
		#region Recetas
			_pedidos = array_create(rss_max, false)
			_basicos = array_create(rss_max, false)
			ia_etapa_meta = [130, 15, 10, 8, 5]
			ia_etapa_credito = [12, 8, 5, 5, 3]
			ia_recetas = array_create(0, null_receta)
			ia_subproducto = array_create(rss_max, -1)
			for(i = 0; i < edificio_max; i++)
				if tag_edificio_construible[i]{
					len_3 = array_length(edificio_precio_id[i])
					for(j = 0; j < len_3; j++)
						_pedidos[edificio_precio_id[i, j]] = true
				}
			for(i = 0; i < len_2; i++){
				n = ia_arbol[i]
				if n.tactica and (n.grupo = IA_GRUPO_EXTRACCION or n.grupo = IA_GRUPO_INDUSTRIA)
					for(j = array_length(n.construir_id) - 1; j >= 0; j--)
						_basicos[n.construir_id[j]] = true
			}
			_basicos[idr_explosivo] = true
			_basicos[idr_uranio_bruto] = true
			_pedidos[idr_explosivo] = true
			for(_rss = 0; _rss < rss_max; _rss++)
				if _pedidos[_rss] and not is_undefined(ia_productor[_rss]){
					#region Crear receta
						n = ia_productor[_rss].nodo
						_proceso = ia_productor[_rss].proceso
						_etapa = ia_etapa_rss[_rss]
						_nivel = min(ceil(_etapa), array_length(ia_etapa_meta) - 1)
						_terrenos = 0
						_bombas = 0
						_ore = array_get_index(ore_recurso, _rss)
						_receta = {
							rss : _rss,
							etapa : _etapa,
							meta : ia_etapa_meta[_nivel],
							peso : max(IA_PESO_MIN, 1 - IA_PESO_ETAPA * _etapa),
							credito : ia_etapa_credito[_nivel],
							ore : -1,
							zonas : 0,
							posible : true,
							edificios : [n.index],
							fabrica : -1,
							plantillas : array_create(0, null_plantilla),
							saladas : array_create(0, null_plantilla),
							opcional : not _basicos[_rss],
							modo : _proceso.modo,
							entradas : _proceso.usa,
							primero : 0,
							desviar : false,
							liquido : _proceso.liquido,
							extras : array_create(0, 0),
							espera : -1,
							previo_id : array_create(0, 0),
							previo_num : array_create(0, 0)}
						if n.grupo = IA_GRUPO_EXTRACCION and array_length(_proceso.usa) = 0{
							_receta.ore = _ore
							_receta.zonas = ia_zona_recurso(_rss)
						}
						else{
							_receta.fabrica = n.index
							ia_sumar_precio(_receta, n.index, 1)
							len_2 = array_length(_proceso.usa)
							for(i = 0; i < len_2; i++){
								_tipo = _proceso.usa[i][0]
								if recurso_combustion[_tipo] > 0 and len_2 > 1{
									_receta.primero = i
									_receta.desviar = true
								}
								if array_length(ia_procesos[_tipo]) > 0 and ia_productor[_tipo].nodo.grupo = IA_GRUPO_INDUSTRIA{
									array_push(_receta.edificios, ia_procesos[_tipo, 0][1])
									ia_sumar_precio(_receta, ia_procesos[_tipo, 0][1], 1)
									_tipo = ia_procesos[_tipo, 0][0]
								}
								_receta.zonas |= ia_zona_recurso(_tipo)
								if ia_productor[_tipo].nodo.index = id_taladro_electrico
									_terrenos++
							}
							if _terrenos > 0{
								array_push(_receta.edificios, id_taladro_electrico)
								ia_sumar_precio(_receta, id_taladro_electrico, _terrenos)
								if _terrenos = 1
									_receta.espera = id_taladro_electrico
							}
							if n.liquido >= 0{
								_bombas = ceil(n.liquido_num / -edificio_flujo_consumo[id_bomba_hidraulica])
								ia_sumar_precio(_receta, id_bomba_hidraulica, _bombas)
								if n.liquido != idl_agua{
									array_push(_receta.edificios, id_bomba_hidraulica)
									_receta.zonas |= IA_ZONA_PETROLEO
								}
							}
							if _proceso.liquido = idl_acido
								array_push(_receta.edificios, id_tuberia)
							if n.grupo = IA_GRUPO_EXTRACCION{
								_receta.ore = _ore
								_receta.zonas = -1
							}
							if n.energia >= IA_ENERGIA_CENTRAL
								array_push(_receta.edificios, id_turbina)
							if _terrenos > 0 or n.energia > 0 or _bombas > 0{
								array_push(_receta.edificios, id_generador, id_cable)
								_receta.zonas |= IA_ZONA_CARBON
							}
							if n.liquido >= 0
								array_push(_receta.edificios, id_tuberia)
							len_2 = array_length(_proceso.da)
							for(i = 0; i < len_2; i++)
								if _proceso.da[i] != _rss
									array_push(_receta.extras, _proceso.da[i])
							for(i = 0; i < 2; i++)
								array_push(_receta.plantillas, {piezas : [[n.index, i, 0, 0, _proceso.modo]], boca : 0, toma : 0, desecho : -1, salida : array_create(0, 0), reserva : array_create(0, 0), liquido : _proceso.liquido, bombas : _bombas, evaporar : (n.liquido = idl_agua)})
							if n.liquido = idl_agua and array_contains(ia_tacticas, id_planta_desalinizadora){
								#region Plantillas con su propia desaladora
									_planta = id_planta_desalinizadora
									_huella = get_size(0, 0, 0, edificio_size[n.index])
									_anillo = get_arround(0, 0, 0, edificio_size[n.index])
									len_2 = array_length(_anillo)
									for(i = 0; i < len_2; i += 2)
										for(m = 0; m < 2; m++){
											_comun = (i + (m = 0 ? 2 : len_2 - 2)) mod len_2
											v = get_size(_anillo[i], _anillo[i + 1], 0, 5)
											for(k = array_length(v) - 1; k >= 0; k--){
												a = v[k & ~1]
												b = v[k | 1]
												_celdas = get_size(a, b, k & 1, edificio_size[_planta])
												if ia_celdas_comunes(_celdas, _huella) or ia_celdas_comunes(_celdas, _anillo)
													continue
												_borde = get_arround(a, b, k & 1, edificio_size[_planta])
												for(j = 0; j < len_2; j += 2){
													_toca = check_tile_usado(_anillo[j], _anillo[j + 1], _borde)
													if _toca != (j = i or j = _comun)
														break
												}
												if j >= len_2
													break
											}
											for(d = 0; d < 2 and k >= 0; d++)
												array_push(_receta.saladas, {piezas : [[n.index, d, 0, 0], [id_tuberia, 0, _anillo[i], _anillo[i + 1]], [_planta, k & 1, a, b]], boca : 0, toma : 2, desecho : 2, salida : [_anillo[_comun], _anillo[_comun + 1]], reserva : array_create(0, 0), liquido : idl_agua_salada, bombas : ceil(edificio_flujo_consumo[_planta] / -edificio_flujo_consumo[id_bomba_hidraulica]), evaporar : false})
										}
								#endregion
							}
						}
					#endregion
					array_push(ia_recetas, _receta)
				}
			array_sort(ia_recetas, function(p, q){
				return p.etapa = q.etapa ? p.rss - q.rss : sign(p.etapa - q.etapa)
			})
			len_2 = array_length(ia_recetas)
			for(i = 0; i < len_2; i++){
				len_3 = array_length(ia_recetas[i].extras)
				for(j = 0; j < len_3; j++)
					ia_subproducto[ia_recetas[i].extras[j]] = ia_recetas[i].fabrica
			}
			ia_subproducto[idr_compuesto_incendiario] = id_refineria_de_petroleo
			ia_subproducto[idr_azufre] = id_refineria_de_petroleo
			ia_subproducto[idr_explosivo] = id_planta_quimica
			ia_subproducto[idr_plastico] = id_refineria_de_petroleo
			#region Receta del ácido
				ia_receta_acido = variable_clone(null_receta)
				ia_receta_acido.rss = -1
				ia_receta_acido.fabrica = id_planta_quimica
				ia_receta_acido.modo = 0
				ia_receta_acido.zonas = IA_ZONA_CARBON
				ia_receta_acido.entradas = [[idr_azufre]]
				ia_sumar_precio(ia_receta_acido, id_planta_quimica, 1)
				for(i = 0; i < 2; i++)
					array_push(ia_receta_acido.plantillas, {piezas : [[id_planta_quimica, i, 0, 0, 0]], boca : 0, toma : 0, desecho : -1, salida : array_create(0, 0), reserva : array_create(0, 0), liquido : -1, bombas : 0, evaporar : false})
			#endregion
			#region Recetas del misil nuclear
				ia_receta_mejora = array_create(100, null_receta)
				ia_receta_mejora[IA_MEJORAR_ACIDO] = ia_receta_acido
				#region Recetas de las fábricas de drones
					for(i = array_length(ia_ejercito) - 1; i >= 0; i--)
						for(j = array_length(ia_ejercito[i]) - 1; j >= 0; j--){
							k = ia_ejercito[i, j]
							_receta = variable_clone(null_receta)
							_receta.rss = -1
							_receta.fabrica = array_contains(fabrica_de_drones_array, k) ? id_fabrica_de_drones : id_fabrica_de_drones_grande
							_receta.edificios = [id_tunel, _receta.fabrica]
							_receta.zonas = IA_ZONA_CARBON
							if _receta.fabrica = id_fabrica_de_drones_grande{
								_receta.liquido = idl_acido
								array_push(_receta.edificios, id_tuberia)
							}
							len_2 = array_length(dron_precio_id[k])
							for(m = 0; m < len_2; m++)
								array_push(_receta.entradas, [dron_precio_id[k, m]])
							len_2 = tag_dron_marino[k] ? 6 : 2
							for(m = 0; m < len_2; m++)
								array_push(_receta.plantillas, {piezas : [[_receta.fabrica, m, 0, 0, k]], boca : 0, toma : 0, desecho : -1, salida : array_create(0, 0), reserva : array_create(0, 0), liquido : _receta.liquido, bombas : 0, evaporar : false})
							ia_receta_mejora[IA_MEJORAR_DRON + k] = _receta
						}
				#endregion
				_receta = variable_clone(null_receta)
				_receta.rss = idr_uranio_enriquecido
				_receta.fabrica = id_refineria_de_metales
				_receta.edificios = [id_refineria_de_metales, id_overflow, id_tuberia, id_generador, id_cable]
				_receta.entradas = [[idr_uranio_bruto]]
				_receta.extras = [idr_uranio_empobrecido]
				_receta.liquido = idl_acido
				_receta.zonas = -1
				ia_receta_mejora[IA_MEJORAR_REFINAR] = _receta
				_receta = variable_clone(null_receta)
				_receta.rss = idr_uranio_enriquecido
				_receta.fabrica = id_planta_de_enriquecimiento
				_receta.edificios = [id_planta_de_enriquecimiento, id_overflow, id_bomba_hidraulica, id_tuberia, id_turbina, id_generador, id_cable]
				_receta.entradas = [[idr_uranio_enriquecido], [idr_uranio_empobrecido]]
				_receta.liquido = idl_agua
				_receta.zonas = -1
				ia_receta_mejora[IA_MEJORAR_ENRIQUECER] = _receta
				_receta = variable_clone(null_receta)
				_receta.rss = -1
				_receta.fabrica = id_silo_de_misiles
				_receta.edificios = [id_silo_de_misiles, id_enrutador, id_overflow, id_selector, id_bomba_hidraulica, id_tuberia, id_generador, id_cable]
				_receta.liquido = idl_petroleo
				_receta.zonas = -1
				for(i = 0; i < 2; i++)
					array_push(_receta.plantillas, {piezas : [[id_silo_de_misiles, i, 0, 0, MISIL_NUCLEAR]], boca : 0, toma : 0, desecho : -1, salida : array_create(0, 0), reserva : array_create(0, 0), liquido : idl_petroleo, bombas : 1, evaporar : false})
				ia_receta_mejora[IA_MEJORAR_SILO] = _receta
				for(i = IA_MEJORAR_REFINAR; i <= IA_MEJORAR_SILO; i++){
					_receta = ia_receta_mejora[i]
					ia_sumar_precio(_receta, _receta.fabrica, 1)
					for(j = 0; j < 2 and i != IA_MEJORAR_SILO; j++)
						array_push(_receta.plantillas, {piezas : [[_receta.fabrica, j, 0, 0]], boca : 0, toma : 0, desecho : -1, salida : array_create(0, 0), reserva : array_create(0, 0), liquido : _receta.liquido, bombas : (i = IA_MEJORAR_ENRIQUECER) ? IA_NUCLEAR_BOMBAS : 0, evaporar : false})
				}
				#region Plantillas de la refinería con los huecos de la planta y del silo
					_receta = ia_receta_mejora[IA_MEJORAR_REFINAR]
					_receta.plantillas = array_create(0, null_plantilla)
					for(m = 0; m < 2; m++){
						_huella = get_size(0, 0, m, edificio_size[id_refineria_de_metales])
						_anillo = get_arround(0, 0, m, edificio_size[id_refineria_de_metales])
						for(d = 0; d < 6; d++)
							for(j = 1; j < 6; j += 4){
								_toca = false
								for(i = array_length(_anillo) - 2; i >= 0 and not _toca; i -= 2){
									#region Overflow de espaldas a la refinería, cinta, Overflow y dos cintas rectas
										_atras = next_to(_anillo[i], _anillo[i + 1], d + 3)
										if not check_tile_usado(_atras[0], _atras[1], _huella)
											continue
										_linea = [_anillo[i], _anillo[i + 1]]
										for(k = 0; k < 4; k++)
											_linea = array_concat(_linea, next_to(_linea[2 * k], _linea[2 * k + 1], d))
										for(k = 2; k < 10; k += 2)
											if check_tile_usado(_linea[k], _linea[k + 1], _anillo)
												break
										_lado = next_to(_linea[0], _linea[1], d + j)
										_otro = next_to(_linea[0], _linea[1], d - j)
										if k < 10 or check_tile_usado(_lado[0], _lado[1], _huella) or check_tile_usado(_otro[0], _otro[1], _huella)
											continue
									#endregion
									_celdas = array_concat(_linea, _otro)
									_planta = ia_hueco_plantilla(_lado, _celdas, _huella, [_linea[2], _linea[3]], id_planta_de_enriquecimiento)
									if is_undefined(_planta)
										continue
									_toca = true
									_celdas = array_concat(_celdas, get_size(_planta[1], _planta[2], _planta[0], edificio_size[id_planta_de_enriquecimiento]))
									for(k = 0; k < 2; k++){
										_silo = ia_hueco_plantilla(next_to(_linea[4], _linea[5], d + (k = 0 ? -j : j)), _celdas, _anillo, _huella, id_silo_de_misiles)
										if not is_undefined(_silo)
											break
									}
									_reservas = is_undefined(_silo) ? [_planta] : [_planta, _silo]
									repeat(array_length(_reservas)){
										array_push(_receta.plantillas, {piezas : [[id_refineria_de_metales, m, 0, 0], [id_overflow, d, _linea[0], _linea[1], true], [id_cinta_transportadora, d, _linea[2], _linea[3]], [id_overflow, d, _linea[4], _linea[5], true], [id_cinta_transportadora, d, _linea[6], _linea[7]]], boca : 0, toma : 0, desecho : -1, salida : [_linea[8], _linea[9]], reserva : _reservas, liquido : idl_acido, bombas : 0, evaporar : false})
										_reservas = [_planta]
									}
								}
							}
					}
				#endregion
				ia_sumar_precio(ia_receta_mejora[IA_MEJORAR_ENRIQUECER], id_bomba_hidraulica, IA_NUCLEAR_BOMBAS)
				ia_sumar_precio(ia_receta_mejora[IA_MEJORAR_SILO], id_bomba_hidraulica, 1)
			#endregion
			ia_metas = [[idr_cobre], [idr_hierro], [idr_bronce, idr_acero], [idr_vidrio, idr_concreto], [idr_explosivo], [idr_uranio_bruto]]
			ia_metas_nucleares = [[idr_electronicos], [idr_aluminio], [-IA_MEJORAR_REFINAR], [-IA_MEJORAR_ENRIQUECER], [-IA_MEJORAR_SILO]]
			ia_obligatorios = ia_metas
			ia_nuclear = false
			ia_sitios_uranio = array_create(0, 0)
			ia_meta_orden = -1
			ia_meta_precio = array_create(rss_max, 0)
			_mejoras = [[id_cinta_rapida_reforzada, 0.4], [id_rifle, 0.35], [id_triturador, 0.3], [id_turbina, 0.25], [id_tuberia_subterranea, 0.2]]
			ia_mejoras = array_filter(_mejoras, function(p){
				return p[0] = control.id_cinta_rapida_reforzada or array_contains(control.ia_tacticas, p[0])
			})
			ia_torres = array_create(0, null_nodo)
			len_2 = array_length(ia_arbol)
			for(i = 0; i < len_2; i++)
				if ia_arbol[i].tactica and ia_arbol[i].grupo = IA_GRUPO_DEFENSA
					array_push(ia_torres, ia_arbol[i])
			array_sort(ia_torres, function(p, q){
				return q.alcance - p.alcance
			})
		#endregion
		#region Industrias
			ia_industrias = array_create(0, 0)
			ia_es_industria = array_create(edificio_max, false)
			ia_edificio_sale = array_create(edificio_max, -1)
			ia_emisores = [id_enrutador, id_selector, id_overflow, id_refineria_de_metales, id_planta_de_enriquecimiento, id_taladro, id_taladro_electrico, id_tunel, id_tunel_salida, id_planta_desalinizadora, id_almacen]
			ia_edificio_sale[id_planta_desalinizadora] = idr_sal
			for(i = 0; i < rss_max; i++){
				len_2 = array_length(ia_procesos[i])
				for(j = 0; j < len_2; j++){
					ia_edificio_sale[ia_procesos[i][j][1]] = i
					array_push(ia_emisores, ia_procesos[i][j][1])
				}
			}
			len_2 = array_length(ia_recetas)
			for(i = 0; i < len_2; i++){
				_receta = ia_recetas[i]
				if _receta.fabrica < 0
					continue
				if ia_es_industria[_receta.fabrica]{
					ia_edificio_sale[_receta.fabrica] = -1
					continue
				}
				ia_es_industria[_receta.fabrica] = true
				ia_edificio_sale[_receta.fabrica] = (array_length(_receta.extras) > 0 or _receta.ore >= 0) ? -1 : _receta.rss
				array_push(ia_industrias, _receta.fabrica)
				array_push(ia_emisores, _receta.fabrica)
			}
			ia_emite = array_create(edificio_max, false)
			len_2 = array_length(ia_emisores)
			for(i = 0; i < len_2; i++)
				ia_emite[ia_emisores[i]] = true
			_lista = [id_turbina, id_fabrica_de_drones, id_refineria_de_metales, id_planta_de_enriquecimiento, id_silo_de_misiles, id_fabrica_de_drones_grande]
			len_2 = array_length(_lista)
			for(i = 0; i < len_2; i++)
				if i > 1 or array_contains(ia_tacticas, _lista[i]){
					ia_es_industria[_lista[i]] = true
					array_push(ia_industrias, _lista[i])
				}
		#endregion
		#region Plantillas de central
			_size = edificio_size[id_turbina]
			_lado = {dir : 0, a : 0, b : 0, c : array_create(0, 0)}
			ia_plantillas_energia = array_create(0, null_plantilla)
			for(d = 0; d < 6; d++){
				_entrada = next_to(0, 0, (d + 3) mod 6)
				_frente = [next_to(0, 0, (d + 1) mod 6), next_to(0, 0, (d + 5) mod 6)]
				_lados = [array_create(0, _lado), array_create(0, _lado)]
				for(i = 0; i < 2; i++){
					v = get_size(_frente[i][0], _frente[i][1], 0, 3)
					len_2 = array_length(v)
					for(j = 0; j < len_2; j += 2)
						for(m = 0; m < 2; m++){
							_pie = get_size(v[j], v[j + 1], m, _size)
							if check_tile_usado(_frente[i][0], _frente[i][1], _pie) and not check_tile_usado(0, 0, _pie) and not check_tile_usado(_entrada[0], _entrada[1], _pie)
								array_push(_lados[i], {dir : m, a : v[j], b : v[j + 1], c : _pie})
						}
				}
				for(m = 0; m < 2; m++){
					_plantilla = undefined
					len_2 = array_length(_lados[0])
					len_3 = array_length(_lados[1])
					for(i = 0; i < len_2 and is_undefined(_plantilla); i++)
						for(j = 0; j < len_3 and is_undefined(_plantilla); j++){
							if _lados[0][i].dir != m or ia_celdas_comunes(_lados[0, i].c, _lados[1, j].c)
								continue
							_usadas = array_concat([0, 0, _entrada[0], _entrada[1]], _lados[0, i].c, _lados[1, j].c)
							v = get_arround(_lados[0, i].a, _lados[0, i].b, m, _size)
							_pipa = undefined
							len_4 = array_length(v)
							for(k = 0; k < len_4; k += 2)
								if not check_tile_usado(v[k], v[k + 1], _usadas) and ia_contactos(v[k], v[k + 1], _lados[1, j].c) > 0 and ia_contactos(v[k], v[k + 1], [0, 0]) = 0
									_pipa = [v[k], v[k + 1]]
							if is_undefined(_pipa)
								continue
							array_push(_usadas, _pipa[0], _pipa[1])
							_plantilla = {
								piezas : [[id_turbina, m, _lados[0, i].a, _lados[0, i].b], [id_turbina, _lados[1][j].dir, _lados[1, j].a, _lados[1, j].b], [id_enrutador, d, 0, 0], [id_tuberia, 0, _pipa[0], _pipa[1]]],
								boca : 2,
								toma : 3,
								desecho : -1,
								salida : array_create(0, 0),
								reserva : array_create(0, 0),
								liquido : idl_agua,
								bombas : ceil(2 * edificio_flujo_consumo[id_turbina] / -edificio_flujo_consumo[id_bomba_hidraulica]),
								evaporar : false}
						}
					if not is_undefined(_plantilla)
						array_push(ia_plantillas_energia, _plantilla)
				}
			}
		#endregion
	#endregion
	edificio_tecnologia_nivel = array_create(edificio_max, -1)
	tecnologia_nivel_edificios = [array_create(0, 0)]
	//Crear nivel mínimo tecnológico
	for(a = 0; a < edificio_max; a++){
		if tag_edificio_construible[a]{
			if array_length(tecnologia_prev[a]) = 0{
				edi_count++
				edificio_tecnologia_nivel[a] = 0
				array_push(tecnologia_nivel_edificios[0], a)
				for(b = 0; b < EQUIPOS; b++)
					array_set(edificio_tecnologia[b], a, true)
			}
		}
		else
			edi_count++
	}
	//Verificar los requisitos tecnológicos
	while edi_count < edificio_max{
		stable = true
		array_push(tecnologia_nivel_edificios, array_create(0, 0))
		for(b = 0; b < edificio_max; b++)
			if tag_edificio_construible[b] and edificio_tecnologia_nivel[b] = -1{
				flag = true
				len_2 = array_length(tecnologia_prev[b])
				for(c = 0; c < len_2; c++)
					if edificio_tecnologia_nivel[tecnologia_prev[b, c]] = -1 or edificio_tecnologia_nivel[tecnologia_prev[b, c]] = array_length(tecnologia_nivel_edificios){
						flag = false
						break
					}
				if flag{
					stable = false
					edi_count++
					edificio_tecnologia_nivel[b] = array_length(tecnologia_nivel_edificios)
					array_push(tecnologia_nivel_edificios[array_length(tecnologia_nivel_edificios) - 1], b)
				}
			}
		if stable{
			show_debug_message("Hay ciclos imposibles")
			break
		}
	}
	//Desbloquear_los edificios básicos
	len_2 = array_length(tecnologia_nivel_edificios[1])
	for(a = 0; a < len_2; a++){
		b = tecnologia_nivel_edificios[1, a]
		flag = true
		len_3 = array_length(tecnologia_prev[b])
		for(c = 0; c < len_3; c++)
			if not edificio_tecnologia[jugador, tecnologia_prev[b, c]]{
				flag = false
				break
			}
		if flag
			array_set(edificio_tecnologia_desbloqueable[jugador], b, true)
	}
#endregion
#region Campaña
	world_visible = array_create(len, 0)
	world_escenario = array_create(len, "")
	world_tutorial = array_create(len, 0)
	world_bioma = array_create(len, bioma_pradera)
	world_semilla = array_create(len, 0)
	world_nivel_territorio = array_create(len, 0)
	world_produccion_id = array_create(len, array_create(0, 0))
	world_produccion_num = array_create(len, array_create(0, 0))
	world_costo_id = array_create(len, array_create(0, 0))
	world_costo_num = array_create(len, array_create(0, 0))
	world_botin_id = array_create(len, array_create(0, 0))
	world_botin_num = array_create(len, array_create(0, 0))
	world_requisitos = array_create(len, array_create(0, 0))
	world_recursos = array_create(len, RECURSOS_NORMAL)
	world_enemigo = array_create(len, false)
	world_mejora = array_create(len, 0)
	mapa_recursos = RECURSOS_NORMAL
	mapa_buffer = -1
	world_xsize = 72
	world_ysize = 144
	world_bioma_sprite = [spr_minimap_1, spr_minimap_3, spr_minimap_7, spr_minimap_2, spr_minimap_6]
	icosaedro_atlas_sprites = world_bioma_sprite
	world_franja = [
		[bioma_nieve, bioma_cueva, bioma_nieve, bioma_nieve, bioma_cueva],
		[bioma_pradera, bioma_pradera, bioma_archipielago, bioma_pradera, bioma_cueva],
		[bioma_desierto, bioma_archipielago, bioma_desierto, bioma_desierto, bioma_archipielago]]
	world_color_oculto = c_black
	world_color_bloqueado = make_color_rgb(110, 110, 120)
	world_color_disponible = make_color_rgb(230, 140, 40)
	world_color_capturado = make_color_rgb(70, 170, 80)
	world_color_enemigo = make_color_rgb(170, 50, 50)
	world_color_capital_enemiga = make_color_rgb(110, 20, 20)
	territorio_actual = -1
	tutorial_nombre = array_create(0, "")
	campanna_defensa_oleadas = [6, 9, 12]
	campanna_partida = PARTIDA_CAMPANNA_ATAQUE
	campanna_debug = false
	campanna_seleccion = -1
	campanna_panel = false
	campanna_tutorial_previo = TUTORIAL_CAMPANNA_NINGUNO
	function set_world(territorio, escenario, tutorial, requisitos, botin_id, botin_num){
		world_escenario[territorio] = escenario
		world_tutorial[territorio] = tutorial
		world_requisitos[territorio] = requisitos
		world_botin_id[territorio] = botin_id
		world_botin_num[territorio] = botin_num
		array_push(tutorial_nombre, escenario)
	}
	function set_territorio(territorio, produccion_id, produccion_num, costo_id, costo_num, cobre = 2, carbon = 2, hierro = 2, uranio = 2, bauxita = 2, petroleo = 2, sal = 1, lava = 1, agua = 1){
		world_recursos[territorio] = (cobre << (2 * ido_cobre)) | (carbon << (2 * ido_carbon)) | (hierro << (2 * ido_hierro)) | (uranio << (2 * ido_uranio)) | (bauxita << RECURSOS_BAUXITA) | (petroleo << RECURSOS_PETROLEO) | (sal << RECURSOS_SAL) | (lava << RECURSOS_LAVA) | (agua << RECURSOS_AGUA)
		world_produccion_id[territorio] = produccion_id
		world_produccion_num[territorio] = produccion_num
		world_costo_id[territorio] = costo_id
		world_costo_num[territorio] = costo_num
	}
	set_world(5, "mision_1.txt", 1, [id_enrutador], [idr_cobre, idr_hierro, idr_bronce, idr_acero], [4, 6, 1, 1])
	set_world(11, "mision_2.txt", 2, [id_horno, id_rifle], [idr_bronce, idr_acero, idr_vidrio], [3, 3, 3])
	set_world(23, "mision_3.txt", 3, [id_generador, id_taladro_electrico, id_torre_reparadora], [idr_concreto, idr_vidrio], [4, 3])
	set_world(26, "mision_4.txt", 4, [id_triturador, id_fabrica_de_concreto, id_bomba_hidraulica, id_tuberia, id_muro], [idr_vidrio, idr_concreto, idr_bronce], [6, 4, 4])
	set_world(7, "mision_5.txt", 5, [id_refineria_de_petroleo, id_planta_quimica, id_ensambladora], [idr_electronicos, idr_plastico], [4, 4])
	set_territorio(0, [idr_acero, idr_hierro], [1, 1], [idr_bronce, idr_acero], [2, 1], 1, 3, 3)
	set_territorio(1, [idr_cobre, idr_hierro], [1, 1], [idr_bronce, idr_acero], [2, 1], 3, 2, 3)
	set_territorio(2, [idr_cobre, idr_hierro, idr_electronicos], [2, 2, 1], [idr_vidrio, idr_concreto], [3, 2], 3, 2, 3)
	set_territorio(3, [idr_acero, idr_hierro, idr_uranio_bruto], [2, 2, 1], [idr_concreto, idr_acero], [4, 4], 1, 3, 3, 3)
	set_territorio(4, [idr_bronce, idr_concreto], [1, 1], [idr_bronce, idr_acero], [2, 1], 3, 3)
	set_territorio(5, [idr_cobre, idr_hierro], [2, 1], array_create(0, 0), array_create(0, 0))
	set_territorio(6, [idr_aluminio, idr_bronce, idr_plastico], [2, 2, 1], [idr_vidrio, idr_concreto], [3, 2], 2, 2, 2, 2, 3, 3)
	set_territorio(7, [idr_plastico, idr_electronicos], [1, 1], [idr_concreto, idr_vidrio, idr_acero], [4, 4, 3])
	set_territorio(8, [idr_cobre, idr_hierro, idr_electronicos], [2, 2, 1], [idr_concreto, idr_acero], [4, 4], 3, 2, 3)
	set_territorio(9, [idr_cobre, idr_hierro], [1, 1], [idr_bronce, idr_acero], [2, 1], 3, 2, 3)
	set_territorio(10, [idr_cobre, idr_hierro, idr_electronicos], [2, 2, 1], [idr_vidrio, idr_concreto], [3, 2], 3, 2, 3)
	set_territorio(11, [idr_bronce, idr_acero], [1, 1], [idr_cobre, idr_hierro], [4, 2])
	set_territorio(12, [idr_acero, idr_hierro], [1, 1], [idr_bronce, idr_acero], [2, 1], 1, 3, 3)
	set_territorio(13, [idr_bronce, idr_concreto, idr_explosivo], [2, 2, 1], [idr_electronicos, idr_plastico], [2, 2], 3, 3)
	set_territorio(14, [idr_bronce, idr_concreto], [1, 1], [idr_bronce, idr_acero], [2, 1], 3, 3)
	set_territorio(15, [idr_acero, idr_hierro, idr_uranio_bruto], [2, 2, 1], [idr_electronicos, idr_plastico], [2, 2], 1, 3, 3, 3)
	set_territorio(16, [idr_acero, idr_hierro], [1, 1], [idr_acero, idr_vidrio], [3, 2], 1, 3, 3)
	set_territorio(17, [idr_vidrio, idr_cobre], [1, 1], [idr_bronce, idr_acero], [2, 1], 3, 2, 1)
	set_territorio(18, [idr_aluminio, idr_bronce, idr_plastico, idr_modulos], [2, 2, 1, 1], [idr_electronicos, idr_plastico], [2, 2], 2, 2, 2, 2, 3, 3)
	set_territorio(19, [idr_aluminio, idr_bronce], [1, 1], [idr_bronce, idr_acero], [2, 1], 2, 2, 2, 2, 3)
	set_territorio(20, [idr_bronce, idr_concreto], [1, 1], [idr_acero, idr_vidrio], [3, 2], 3, 3)
	set_territorio(21, [idr_acero, idr_hierro, idr_uranio_bruto], [2, 2, 1], [idr_vidrio, idr_concreto], [3, 2], 1, 3, 3, 3)
	set_territorio(22, [idr_aluminio, idr_bronce], [1, 1], [idr_acero, idr_vidrio], [3, 2], 2, 2, 2, 2, 3)
	set_territorio(23, [idr_vidrio, idr_cobre], [2, 1], [idr_bronce, idr_acero, idr_vidrio], [3, 2, 1])
	set_territorio(24, [idr_vidrio, idr_cobre], [1, 1], [idr_acero, idr_vidrio], [3, 2], 3, 2, 1)
	set_territorio(25, [idr_acero, idr_hierro], [1, 1], [idr_bronce, idr_acero], [2, 1], 1, 3, 3)
	set_territorio(26, [idr_concreto, idr_acero], [1, 2], [idr_vidrio, idr_concreto, idr_acero], [3, 2, 2])
	set_territorio(27, [idr_bronce, idr_concreto, idr_explosivo], [2, 2, 1], [idr_concreto, idr_acero], [4, 4], 3, 3)
	set_territorio(28, [idr_vidrio, idr_cobre], [1, 1], [idr_bronce, idr_acero], [2, 1], 3, 2, 1)
	set_territorio(29, [idr_aluminio, idr_bronce], [1, 1], [idr_bronce, idr_acero], [2, 1], 2, 2, 2, 2, 3)
	set_territorio(30, [idr_vidrio, idr_cobre, idr_bateria], [2, 2, 1], [idr_concreto, idr_acero], [4, 4], 3, 2, 1)
	set_territorio(31, [idr_vidrio, idr_cobre, idr_bateria], [2, 2, 1], [idr_vidrio, idr_concreto], [3, 2], 3, 2, 1)
	for(a = 0; a < len; a++){
		latitud = abs(darctan2(icosaedro_normal[a][1], point_distance(0, 0, icosaedro_normal[a][0], icosaedro_normal[a][2])))
		longitud = floor(((darctan2(icosaedro_normal[a][0], icosaedro_normal[a][2]) + 360) mod 360) / 72)
		world_bioma[a] = latitud > 70 ? bioma_nieve : world_franja[latitud > 40 ? 0 : (latitud > 20 ? 1 : 2)][longitud]
	}
	len_2 = array_length(tutorial_nombre)
	for(a = 1; a <= len_2; a++){
		b = array_get_index(world_tutorial, a)
		world_nivel_territorio[b] = a
		array_push(cola, b)
		pila = array_concat(array_create(0, 0), world_requisitos[b])
		while array_length(pila) > 0{
			c = array_pop(pila)
			if tecnologia_mision[c] >= a
				show_debug_message($"###ADVERTENCIA###\n  {edificio_nombre[c]} exige la misión {tecnologia_mision[c]} y es requisito de la misión {a}")
			pila = array_concat(pila, tecnologia_prev[c])
		}
	}
	for(a = 0; a < array_length(cola); a++)
		for(b = array_length(icosaedro_vecino[cola[a]]) - 1; b >= 0; b--){
			c = icosaedro_vecino[cola[a]][b]
			if world_nivel_territorio[c] = 0{
				world_nivel_territorio[c] = world_nivel_territorio[cola[a]]
				array_push(cola, c)
			}
		}
	campanna_estado_inicial()
	ini_open("settings.ini")
	for(a = 0; a < len; a++){
		world_visible[a] = ini_read_real("World estado", string(a), world_visible[a])
		world_enemigo[a] = bool(ini_read_real("World enemigo", string(a), world_enemigo[a]))
		world_mejora[a] = ini_read_real("World mejora", string(a), world_mejora[a])
		world_semilla[a] = ini_read_real("World semilla", string(a), -1)
		if world_semilla[a] = -1{
			world_semilla[a] = irandom(0x7FFFFFFF)
			ini_write_real("World semilla", string(a), world_semilla[a])
		}
		if world_visible[a] = 2 and world_tutorial[a] > 0
			world_nivel = max(world_nivel, world_tutorial[a] + 1)
	}
	world_nivel = ini_read_real("Campanna", "nivel", world_nivel)
	campanna_turno = ini_read_real("Campanna", "turno", campanna_turno)
	campanna_en_curso = ini_read_real("Campanna", "en_curso", campanna_en_curso)
	campanna_defensa = ini_read_real("Campanna", "defensa", campanna_defensa)
	campanna_defensa_iniciada = bool(ini_read_real("Campanna", "defensa_iniciada", campanna_defensa_iniciada))
	campanna_mensaje = ini_read_real("Campanna", "mensaje", campanna_mensaje)
	for(a = 0; a < rss_max; a++)
		campanna_recursos[a] = ini_read_real("Campanna recursos", string(a), campanna_recursos[a])
	for(a = 0; a < edificio_max; a++)
		campanna_tecnologia[a] = bool(ini_read_real("Campanna tecnologia", string(a), campanna_tecnologia[a]))
	ini_close()
#endregion
//Redes electricas
null_red = def_red()
null_edificio.red = null_red
redes = array_create(0, null_red)
//Flujos de líquidos
null_flujo = def_flujo()
null_edificio.flujo = null_flujo
null_edificio.flujo_2 = null_flujo
flujos = array_create(0, null_flujo)
null_explosion = {
	x : 0,
	y : 0,
	edificio : null_edificio,
	radio : 0,
	dmg : 0,
	incendiario : false,
	jugador : 0
}
explosion_queue = array_create(0, null_explosion)
set_idioma()
biome_seed = bioma_pradera
seed = random_get_seed()
gpu_probar()
while not generar_mapa(seed, bioma_receta[biome_seed]){}
bioma = biome_seed
