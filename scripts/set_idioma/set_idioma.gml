function set_idioma(){
	with control{
		var a = 0, len = 0, len_2 = 0, b = 0
		if idioma = IDIOMA_INGLES{
			CONTROL_NOMBRE = ["Left", "Right", "Up", "Down", "Pause", "Menu", "Toggle Sound", "Toggle Waves", "Hide Interface", "Show Information", "Show Vectors", "Encyclopedia", "Rotate Building", "Rebuild Buildings", "Show Networks", "Show Flows", "Create Blueprint", "See Players"]
			categoria_nombre[0] = "Transport"
			categoria_nombre[1] = "Extraction"
			categoria_nombre[2] = "Production"
			categoria_nombre[3] = "Electricity"
			categoria_nombre[4] = "Liquids"
			categoria_nombre[5] = "Defense"
			categoria_nombre[6] = "Logic"
			categoria_nombre[7] = "Drons"
			#region Consejos
				consejos_nombre = ["Camera Controls", "Construction", "Power Networks", "Pipelines", "Processors", "Uranium", "Energy Balance", "Looping Belt", "Distant Generator", "Cable Losses", "Furnace without Fuel", "Blocked Belt", "Choosing a Liquid", "Plant without Cooling", "Producing Modules", "Rebuilding", "Mule Drone", "First Processor", "Resources Useless in the Core", "Naval Drones", "The Weather", "Nuclear Fuel", "Depleted Deposit", "Salt Water", "Oil Refinery", "Expanding Enemies", "Enemy Empire", "Enemy Capital"]
				consejos_texto = [[
					"Camera controls can be modified in the controls menu",
					$"Access the menu by pressing Escape -> Controls",
					$"{chr(CONTROL_LEFT)}{chr(CONTROL_RIGHT)}{chr(CONTROL_UP)}{chr(CONTROL_DOWN)} to move the camera.",
					$"{chr(CONTROL_LEFT)}{chr(CONTROL_RIGHT)}{chr(CONTROL_UP)}{chr(CONTROL_DOWN)} + Left Shift to move faster.",
					$"Mouse Wheel + Left Control to zoom.",
					$"{chr(CONTROL_HIDEUI)} to hide/show the interface."
				],[
					"Right Click on a building to destroy it.",
					"Right Click on empty terrain to open the construction menu.",
					$"Mouse Wheel or {chr(CONTROL_ROTAR)} to rotate the building.",
					"Left Click to build.",
					"Hold Left Click to drag Conveyor Belts, Pipelines, Power Nodes, and Walls.",
					"Some buildings require special terrain to be built.",
					$"{chr(CONTROL_ROTAR)} to reverse the direction of a "
				],[
					"Power networks allow Producing, Transporting, Storing, and Consuming energy between buildings.",
					"Buildings that Produce energy are:",
					"Buildings that Transport energy are:",
					"Buildings that Store energy are:",
					"Buildings that Consume energy are:",
					$"If a network generates more than {ENERGIA_LIBRE}, its cables waste part of the excess. The more cables it has, the more is lost; towers do not count."
				],[
					"Pipeline networks allow liquids to move between buildings.",
					"Liquids can be produced in some buildings or extracted with",
					"They can then be transported using",
					"They can also be stored in",
					"There are several different liquids, and they should not be mixed.",
					"The following buildings use "
				],[
					"allow programming a sequence of instructions executed while powered",
					"They can also be linked to other buildings to read data or control them",
					"The available instructions are",
					"allow writing to an output message from the",
					"allows storing up to 64 values",
					"allows drawing based on instructions given by processors",
				],[
					"",
					" is extracted directly using a ",
					"It is useful for building",
					"And it is used in",
					"It can then be processed in ",
					"to separate the ",
					"from the",
					"These variants can be used as a replacement for",
					"Additionally,",
					"is used to",
					"Produce power in ",
					"Produce Nuclear Weapons in ",
					"Enrich Uranium in "
				],[
					"When a network consumes more energy than it produces, all of its buildings work slower. When it produces more than it needs, the excess is wasted unless you store it in Batteries."
				],[
					"A belt that runs next to a building picks up what it produces. If that same line ends in the building, those resources come back to it and can block the line. Change the route or use a Reinforced Conveyor Belt, which only takes resources from behind."
				],[
					"A generator far from the Core is harder to defend. Flying enemies can attack it and prefer generators over factories. Protect it with towers or build it closer."
				],[
					$"The cables of a network that generates more than {ENERGIA_LIBRE} waste part of the excess. Use fewer cables, connect it with High Voltage Towers or split it into several networks."
				],[
					"A Furnace needs fuel to work, besides the materials. Send it Coal or Incendiary Compound."
				],[
					"If the building at the end of a belt does not accept a resource, the whole line stops. Divert it earlier with a Sorter to a building that uses it."
				],[
					"This pipe touches systems with different liquids, which cannot be mixed. " + (DEVISE ? "Before building it, turn the Mouse Wheel to choose which one to connect it to." : "Before confirming it, tap in the circle the liquid to connect it to.")
				],[
					"While it burns fuel, a Nuclear Plant needs Water without interruption. If it runs short, for example because its pump lost power, it keeps losing health and, when destroyed, it explodes and devastates everything around it. Secure the power of its pumps and keep Water in Storages."
				],[
					"Two Assemblers built next to each other link together and produce Modules from Electronics, Plastic and Batteries. If you only want Electronics, keep them apart."
				],[
					"Destroyed buildings can be recovered. " + (DEVISE ? $"Hold {chr(CONTROL_REPARAR)} to see them and Left Click each one to rebuild it, or Right Click to discard it." : "Pick the rebuild tool to see them and tap each one to raise it again.")
				],[
					"The Mule carries resources, but it needs orders. Build a Cargo Port and tell it which resource to carry and between which buildings. Then select the Mule and " + (DEVISE ? "Right Click the Port to link it." : "tap the Port to link it.")
				],[
					"Click the Processor to add instructions and link it to the buildings you want to read or control. It only works when connected to a network with power."
				],[
					"Sand, Stone, Coal, Incendiary Compound and Sulfur are not used to build or research, so there is no point in taking them to the Core. Send them to the buildings that use them."
				],[
					"A drone factory next to water can also build naval drones: the Boat in the Drone Factory and the Destroyer in the Large Drone Factory. They only move on water."
				],[
					"The weather changes every few minutes. Rain and storms bring less light, so Solar Panels and Evaporation Pumps yield less. On grasslands and snow, the Atmospheric Extractor gives more Water. In the desert, towers and drones reach half as far."
				],[
					"Raw Uranium must be purified before it can be used as fuel. Take it to a Metal Refinery with Acid: about 1 in 100 comes out as Enriched Uranium, which the Nuclear Plant burns, and the rest as Depleted Uranium."
				],[
					"Surface deposits of Copper, Iron and Coal run out. An Electric Drill on Cupric or Ferric Stone, however, extracts without limit: crush that stone and take the sand to a Metal Refinery to get Copper or Iron."
				],[
					"Salt Water is no use in buildings that ask for Water, such as Turbines or Concrete Factories. Run it through a Desalination Plant first, which also produces Salt."
				],[
					"Click the Refinery and move the bar to set the temperature: at the minimum it only produces Sulfur, halfway only Plastic and at the maximum only Incendiary Compound. In between it produces a mix."
				],[
					""
				],[
					"Red territories belong to the enemy empire, which wants the whole planet for itself. Every turn it takes one more territory and, when it reaches yours, it will attack them."
				],[
					"This is the capital of the enemy empire. Conquer it and you will defeat the whole empire at once."
				]]
			#endregion
			#region Drones
				dron_descripcion[idd_arana] = "Fires a laser at nearby enemies"
				dron_descripcion[idd_barco] = "Fires artillery and can only move on water"
				dron_descripcion[idd_bombardero] = "Flies over its enemies, dropping devastating explosives in a straight line"
				dron_descripcion[idd_destructor] = "Basically a heavy artillery battery that attacks from the sea. Doesn't attack aerial units"
				dron_descripcion[idd_helicoptero] = "Advanced aerial unit, attacks from a distance"
				dron_descripcion[idd_kamikaze] = "Approaches its target and explodes, dealing damage"
				dron_descripcion[idd_minero] = "Mines resources on the map and delivers them to a nearby Storage"
				dron_descripcion[idd_mula] = "Transports resources between Cargo Ports"
				dron_descripcion[idd_reconstructor] = "Rebuilds destroyed buildings"
				dron_descripcion[idd_reparador] = "Repairs damaged buildings"
				dron_descripcion[idd_tanque] = "Heavy siege unit that fires explosives, damaging everything around it"
				dron_descripcion[idd_titan] = "Ultimate ground unit that fires a long-range explosive barrage. Doesn't attack aerial units"
				dron_nombre[idd_arana] = "Spider"
				dron_nombre[idd_barco] = "Boat"
				dron_nombre[idd_bombardero] = "Bomber"
				dron_nombre[idd_destructor] = "Destroyer"
				dron_nombre[idd_helicoptero] = "Helicopter"
				dron_nombre[idd_kamikaze] = "Kamikaze"
				dron_nombre[idd_minero] = "Miner"
				dron_nombre[idd_mula] = "Mule"
				dron_nombre[idd_reconstructor] = "Reconstructor"
				dron_nombre[idd_reparador] = "Repair Unit"
				dron_nombre[idd_tanque] = "Tank"
				dron_nombre[idd_titan] = "Titan"
			#endregion
			#region Edificios
				edificio_descripcion[id_almacen] = "Stores and distributes resources for later use"
				edificio_descripcion[id_antena] = "Sends and Recibes data from a processor through a certain frecuence"
				edificio_descripcion[id_bateria] = "Stores surplus energy so it can be used later"
				edificio_descripcion[id_bomba_de_evaporacion] = "Slowly extracts Water through evaporation"
				edificio_descripcion[id_bomba_hidraulica] = "Extracts liquids from the ground using energy. On Ice it extracts Water, but it must also burn Coal or Incendiary Compound"
				edificio_descripcion[id_cable] = "Connects nearby buildings to the power grid"
				edificio_descripcion[id_cinta_grande] = "Transports drones between factories"
				edificio_descripcion[id_cinta_rapida] = "Improved version of the Conveyor Belt that carries items faster"
				edificio_descripcion[id_cinta_transportadora] = "Moves resources from one place to another"
				edificio_descripcion[id_cinta_reforzada] = "Tougher Conveyor Belt that only takes items from behind or from another reinforced belt"
				edificio_descripcion[id_cinta_rapida_reforzada] = "Tougher Fast Conveyor that only takes items from behind or from another reinforced belt"
				edificio_descripcion[id_cruce] = "Lets two conveyor belt lines cross over each other"
				edificio_descripcion[id_deposito] = "Stores large amounts of liquid"
				edificio_descripcion[id_energia_infinita] = "Generates energy out of magic"
				edificio_descripcion[id_enrutador] = "Distributes resources in three directions"
				edificio_descripcion[id_ensambladora] = "Uses Copper and Plastic to produce Electronics"
				edificio_descripcion[id_extractor_atmosferico] = "Extracts Water from the atmosphere, ideal for terrain where it is hard to obtain"
				edificio_descripcion[id_fabrica_de_concreto] = "Produces Concrete out of Stone, Water and any type of Sand"
				edificio_descripcion[id_fabrica_de_drones] = "Builds small drones using resources and energy"
				edificio_descripcion[id_fabrica_de_drones_grande] = "Builds larger drones using Acid"
				edificio_descripcion[id_fabrica_de_lubricante] = "Creates Lubricant out of Oil, useful for speeding up drills and turrets"
				edificio_descripcion[id_generador] = "Generates energy by burning any fuel"
				edificio_descripcion[id_generador_geotermico] = "Generates energy by evaporating Water, must be built on Lava"
				edificio_descripcion[id_horno] = "Uses fuel and raw materials to produce Bronze, Steel, Glass and Aluminium"
				edificio_descripcion[id_horno_de_lava] = "Like the regular Furnace, but uses the heat of Lava to smelt faster"
				edificio_descripcion[id_horno_electrico] = "Smelts Copper, Iron, Sand or Alumina using large amounts of energy"
				edificio_descripcion[id_lanzallamas] = "Burns enemies using combustible resources. Can be boosted with Oil"
				edificio_descripcion[id_laser] = "Fires a constant laser whose damage depends on the available energy"
				edificio_descripcion[id_liquido_infinito] = "Generates the liquid of your choice out of magic"
				edificio_descripcion[id_memoria] = "Stores up to 128 values"
				edificio_descripcion[id_mensaje] = "Lets you write messages"
				edificio_descripcion[id_mina] = "Sits in place and detonates when ground enemies walk over it"
				edificio_descripcion[id_modulo] = "Improves the stats of a building"
				edificio_descripcion[id_mortero] = "Fires Explosives at long range. Can be upgraded with Incendiary Compound. Doesn't attack aerial units"
				edificio_descripcion[id_muro] = "Blocks enemy fire while letting your own defenses shoot through"
				edificio_descripcion[id_muro_reforzado] = "Improved version of the Wall, tougher and better"
				edificio_descripcion[id_nucleo] = "Your command center. Every resource is stored here, and you must protect it at all costs"
				edificio_descripcion[id_onda_de_choque] = "Charges up and releases a large shockwave that damages and slows every enemy in range"
				edificio_descripcion[id_overflow] = "Diverts resources to the sides once there is no room ahead"
				edificio_descripcion[id_panel_solar] = "Generates clean energy from the sun"
				edificio_descripcion[id_pantalla] = "Draws images sent from a Processor"
				edificio_descripcion[id_perforadora_de_petroleo] = "Produces Oil in exchange for a lot of energy"
				edificio_descripcion[id_planta_de_enriquecimiento] = "Recycles Uranium, consuming large amounts of Water and energy"
				edificio_descripcion[id_planta_de_reciclaje] = "Recovers part of the resources from nearby destroyed enemies and buildings"
				edificio_descripcion[id_planta_desalinizadora] = "Purifies Salt Water to extract Salt and fresh Water"
				edificio_descripcion[id_planta_nuclear] = "Consumes Enriched Uranium and a lot of Water to generate a lot of energy"
				edificio_descripcion[id_planta_quimica] = "Produces and processes several Acid-related resources"
				edificio_descripcion[id_procesador] = "Runs logic instructions"
				edificio_descripcion[id_puerto_de_carga] = $"Add up to {PUERTO_CARGA_INSTRUCCIONES} transport instructions for Mule drones"
				edificio_descripcion[id_recurso_infinito] = "Generates resources out of magic"
				edificio_descripcion[id_refineria_de_metales] = "Refines Cupric Sand, Ferric Sand or Raw Uranium using Acid"
				edificio_descripcion[id_refineria_de_petroleo] = "Uses fractional distillation to extract Plastic, Incendiary Compound and Sulfur from Oil"
				edificio_descripcion[id_rifle] = "Armor-piercing defense that fires Bronze, Steel or Uranium"
				edificio_descripcion[id_selector] = "Lets one specific resource through while diverting the rest to the sides"
				edificio_descripcion[id_silo_de_misiles] = "Allows missiles to be built and launched"
				edificio_descripcion[id_taladro] = "Mines Copper, Iron and Coal. Can be boosted with Lubricant"
				edificio_descripcion[id_taladro_de_explosion] = "Uses Explosives to extract one resource from every mineable tile in its area"
				edificio_descripcion[id_taladro_electrico] = "Improved Drill that also extracts Stone and Sand from the ground, but consumes energy. Can be boosted with Lubricant"
				edificio_descripcion[id_torre_basica] = "Simple defense, can fire Copper, Iron or Plastic"
				edificio_descripcion[id_torre_de_alta_tension] = "Connects power grids across long distances"
				edificio_descripcion[id_torre_reparadora] = "Repairs nearby buildings using energy"
				edificio_descripcion[id_triturador] = "Crushes each type of Stone into its own Sand, Sulfated Stone into Sulfur and Bauxite into Alumina. Lubricant makes it faster"
				edificio_descripcion[id_tuberia] = "Connects structures to carry liquids between them"
				edificio_descripcion[id_tuberia_subterranea] = "Connects liquid networks underground"
				edificio_descripcion[id_tunel] = "Links underground with another Tunnel to pass resources between them"
				edificio_descripcion[id_tunel_salida] = "Links underground with another Tunnel to pass resources between them"
				edificio_descripcion[id_turbina] = "Generates energy out of fuel and Water"
				edificio_nombre[id_almacen] = "Warehouse"
				edificio_nombre[id_antena] = "Antena"
				edificio_nombre[id_bateria] = "Battery"
				edificio_nombre[id_bomba_de_evaporacion] = "Evaporation Pump"
				edificio_nombre[id_bomba_hidraulica] = "Hydraulic Pump"
				edificio_nombre[id_cable] = "Cable"
				edificio_nombre[id_cinta_grande] = "Large Conveyor"
				edificio_nombre[id_cinta_rapida] = "Fast Conveyor"
				edificio_nombre[id_cinta_transportadora] = "Conveyor Belt"
				edificio_nombre[id_cinta_reforzada] = "Reinforced Conveyor Belt"
				edificio_nombre[id_cinta_rapida_reforzada] = "Reinforced Fast Conveyor"
				edificio_nombre[id_cruce] = "Crossing"
				edificio_nombre[id_deposito] = "Storage"
				edificio_nombre[id_energia_infinita] = "Infinite Energy"
				edificio_nombre[id_enrutador] = "Router"
				edificio_nombre[id_ensambladora] = "Assembler"
				edificio_nombre[id_extractor_atmosferico] = "Atmospheric Extractor"
				edificio_nombre[id_fabrica_de_concreto] = "Concrete Factory"
				edificio_nombre[id_fabrica_de_drones] = "Drone Factory"
				edificio_nombre[id_fabrica_de_drones_grande] = "Large Drone Factory"
				edificio_nombre[id_fabrica_de_lubricante] = "Lubricant Factory"
				edificio_nombre[id_generador] = "Generator"
				edificio_nombre[id_generador_geotermico] = "Geothermal Generator"
				edificio_nombre[id_horno] = "Furnace"
				edificio_nombre[id_horno_de_lava] = "Lava Furnace"
				edificio_nombre[id_horno_electrico] = "Electric Furnace"
				edificio_nombre[id_lanzallamas] = "Flamethrower"
				edificio_nombre[id_laser] = "Laser"
				edificio_nombre[id_liquido_infinito] = "Infinite Liquid"
				edificio_nombre[id_memoria] = "Memory"
				edificio_nombre[id_mensaje] = "Message"
				edificio_nombre[id_mina] = "Land Mine"
				edificio_nombre[id_modulo] = "Module"
				edificio_nombre[id_mortero] = "Mortar"
				edificio_nombre[id_muro] = "Wall"
				edificio_nombre[id_muro_reforzado] = "Reinforced Wall"
				edificio_nombre[id_nucleo] = "Core"
				edificio_nombre[id_onda_de_choque] = "Shockwave"
				edificio_nombre[id_overflow] = "Overflow"
				edificio_nombre[id_panel_solar] = "Solar Panel"
				edificio_nombre[id_pantalla] = "Display"
				edificio_nombre[id_perforadora_de_petroleo] = "Oil Driller"
				edificio_nombre[id_planta_de_enriquecimiento] = "Enrichment Plant"
				edificio_nombre[id_planta_de_reciclaje] = "Recycling Plant"
				edificio_nombre[id_planta_desalinizadora] = "Desalination Plant"
				edificio_nombre[id_planta_nuclear] = "Nuclear Plant"
				edificio_nombre[id_planta_quimica] = "Chemical Plant"
				edificio_nombre[id_procesador] = "Processor"
				edificio_nombre[id_puerto_de_carga] = "Cargo Port"
				edificio_nombre[id_recurso_infinito] = "Infinite Resource"
				edificio_nombre[id_refineria_de_metales] = "Metal Refinery"
				edificio_nombre[id_refineria_de_petroleo] = "Oil Refinery"
				edificio_nombre[id_rifle] = "Rifle"
				edificio_nombre[id_selector] = "Sorter"
				edificio_nombre[id_silo_de_misiles] = "Missile Silo"
				edificio_nombre[id_taladro] = "Drill"
				edificio_nombre[id_taladro_de_explosion] = "Explosion Drill"
				edificio_nombre[id_taladro_electrico] = "Electric Drill"
				edificio_nombre[id_torre_basica] = "Basic Tower"
				edificio_nombre[id_torre_de_alta_tension] = "High Voltage Tower"
				edificio_nombre[id_torre_reparadora] = "Repair Tower"
				edificio_nombre[id_triturador] = "Crusher"
				edificio_nombre[id_tuberia] = "Pipe"
				edificio_nombre[id_tuberia_subterranea] = "Underground Pipe"
				edificio_nombre[id_tunel] = "Tunnel"
				edificio_nombre[id_tunel_salida] = "Tunnel Exit"
				edificio_nombre[id_turbina] = "Turbine"
			#endregion
			#region Liquidos
				liquido_nombre[idl_acido] = "Acid"
				liquido_nombre[idl_agua] = "Water"
				liquido_nombre[idl_agua_salada] = "Salt Water"
				liquido_nombre[idl_lava] = "Lava"
				liquido_nombre[idl_lubricante] = "Lubricant"
				liquido_nombre[idl_petroleo] = "Oil"
			#endregion
			misiles_descripcion[0] = "A simple guided missile"
			misiles_descripcion[1] = "Destroys an area with multiple explosions"
			misiles_descripcion[2] = "Destroys the enemy base and instantly wins the match"
			misiles_nombre[0] = "Cruise Missile"
			misiles_nombre[1] = "Cluster Missile"
			misiles_nombre[2] = "Nuclear Missile"
			objetivos_nombre[idm_conseguir] = "obtain"
			objetivos_nombre[idm_tener_acumulado] = "have stored"
			objetivos_nombre[idm_construir] = "build"
			objetivos_nombre[idm_tener_construido] = "have built"
			objetivos_nombre[idm_sobrevivir_oleadas] = "survive"
			objetivos_nombre[idm_sin_objetivo] = "no objective"
			objetivos_nombre[idm_apretar_ADWS] = "press ADWS"
			objetivos_nombre[idm_cargar_edificio] = "load building"
			objetivos_nombre[idm_destruir_edificio] = "destroy building"
			planta_quimica_descripcion[0] = "Consumes Sulfur and energy to produce Acid"
			planta_quimica_descripcion[1] = "Uses Incendiary Compound and Acid to produce Explosives"
			planta_quimica_descripcion[2] = "Uses Acid, Copper, and energy to produce Batteries"
			planta_quimica_receta[0] = "Acid"
			planta_quimica_receta[1] = "Explosives"
			planta_quimica_receta[2] = "Batteries"
			#region Procesador
				procesador_instrucciones_nombre[0] = "Continue"
				procesador_instrucciones_nombre[1] = "Assign variable"
				procesador_instrucciones_nombre[2] = "Single-variable operations"
				procesador_instrucciones_nombre[3] = "Two-variable operations"
				procesador_instrucciones_nombre[4] = "Jump to line"
				procesador_instrucciones_nombre[5] = "Read building information"
				procesador_instrucciones_nombre[6] = "Control building"
				procesador_instrucciones_nombre[7] = "Read memory data"
				procesador_instrucciones_nombre[8] = "Write memory data"
				procesador_instrucciones_nombre[9] = "Draw to screen"
				procesador_instrucciones_descripcion = [
					"This instruction does nothing; it is used to make the processor spend time",
					"This instruction allows assigning a value (number or text) to a processor variable",
					"This instruction allows modifying a processor variable",
					"This instruction allows operating on two processor variables and obtaining the result",
					"This instruction has a condition that, if fulfilled, causes the process cycle to jump to the selected line",
					"This instruction reads information from one of the buildings linked to the processor",
					"This instruction allows controlling one of the buildings linked to the processor",
					"This instruction allows reading a variable from another processor or memory",
					"This instruction allows writing a variable to another processor, message, or memory",
					"This instruction allows sending drawing commands to a linked screen"]
				procesador_nombres_1var = ["sine", "cosine", "tangent", "random", "floor", "round", "ceil", "square", "square root", "pi"]
				procesador_nombres_2var = [" + ", " - ", " * ", " / ", " integer division ", " modulo ", " or ", " and ", " xor ", " << ", " >> ", " power "]
				procesador_nombres_draw = ["Clear", "Draw flush", "Color grb", "Color hsv", "Rectangle", "Line", "Triangle", "Circle", "Text", "Point"]
				procesador_nombres_read_data = ["eneabled", "load", "liquid type", "liquid storage", "liquid capacity", "liquido production", "liquid consume", "energy storage", "energy capacity", "energy production", "energy consume", "mode", "select"]
			#endregion
			#region Recursos
				recurso_descripcion[idr_acero] = "Useful resource for constructing mid-tier infrastructure"
				recurso_descripcion[idr_arena] = "Resource required for producing refined goods such as Glass or Concrete"
				recurso_descripcion[idr_arena_cuprica] = "Can be used as Sand to produce Concrete, or refined with Acid in a Metal Refinery to obtain Copper"
				recurso_descripcion[idr_arena_ferrica] = "Can be used as Sand to produce Concrete, or refined with Acid in a Metal Refinery to obtain Iron"
				recurso_descripcion[idr_azufre] = "Essential for producing Acid in a Chemical Plant"
				recurso_descripcion[idr_bateria] = "Resource required for producing all types of Drones"
				recurso_descripcion[idr_bronce] = "Useful resource for constructing mid-tier infrastructure"
				recurso_descripcion[idr_carbon] = "Basic fuel, useful for operating Furnaces and Generators"
				recurso_descripcion[idr_cobre] = "Basic resource, essential for early buildings. Can be refined to obtain Bronze"
				recurso_descripcion[idr_compuesto_incendiario] = "Advanced fuel, more efficient and durable than Coal"
				recurso_descripcion[idr_concreto] = "Resource used for building mid-tier infrastructure"
				recurso_descripcion[idr_electronicos] = "Resource used to produce drones and advanced or processing buildings"
				recurso_descripcion[idr_explosivo] = "Explosive resource, used as ammunition or for heavy mining"
				recurso_descripcion[idr_hierro] = "Basic resource, essential for early buildings"
				recurso_descripcion[idr_modulos] = "Research Modules and build two Assemblers next to each other to start producing them"
				recurso_descripcion[idr_piedra] = "Resource required for producing Concrete. Can be transformed into Sand in a Crusher"
				recurso_descripcion[idr_piedra_cuprica] = "Can be used as normal Stone or crushed into Cupric Sand to obtain Copper"
				recurso_descripcion[idr_piedra_ferrica] = "Can be used as normal Stone or crushed into Ferric Sand to obtain Iron"
				recurso_descripcion[idr_piedra_sulfatada] = "Can be used as normal Stone or crushed to obtain Sulfur"
				recurso_descripcion[idr_plastico] = "Lightweight material, useful for Drone production"
				recurso_descripcion[idr_sal] = "Useful resource for improving other industrial processes such as the chemical plant, oil refinery, and glass production"
				recurso_descripcion[idr_vidrio] = "Resource used in heavy infrastructure, optics and chemical processing"
				recurso_descripcion[idr_uranio_bruto] = "Unrefined uranium, useful as ammunition. Can be refined to separate Depleted Uranium from Enriched Uranium"
				recurso_descripcion[idr_uranio_empobrecido] = "Uranium-238, required to support energy production in Nuclear Plants and useful as ammunition"
				recurso_descripcion[idr_uranio_enriquecido] = "Uranium-235, useful for power generation in Nuclear Plants"
				recurso_descripcion[idr_bauxita] = "Stone that can be crushed to produce Alumina"
				recurso_descripcion[idr_alumina] = "Abrasive sand that is smelted in a Furnace to produce Aluminium. It can also improve Drill output or be used as Sand to produce Concrete"
				recurso_descripcion[idr_aluminio] = "Lightweight material used for high-tech structures and to build aerial and naval drones"
				recurso_nombre[idr_acero] = "Steel"
				recurso_nombre[idr_arena] = "Sand"
				recurso_nombre[idr_arena_cuprica] = "Cupric Sand"
				recurso_nombre[idr_arena_ferrica] = "Ferric Sand"
				recurso_nombre[idr_azufre] = "Sulfur"
				recurso_nombre[idr_bateria] = "Battery"
				recurso_nombre[idr_bronce] = "Bronze"
				recurso_nombre[idr_carbon] = "Coal"
				recurso_nombre[idr_cobre] = "Copper"
				recurso_nombre[idr_compuesto_incendiario] = "Incendiary Compound"
				recurso_nombre[idr_concreto] = "Concrete"
				recurso_nombre[idr_electronicos] = "Electronics"
				recurso_nombre[idr_explosivo] = "Explosive"
				recurso_nombre[idr_hierro] = "Iron"
				recurso_nombre[idr_modulos] = "Modules"
				recurso_nombre[idr_piedra] = "Stone"
				recurso_nombre[idr_piedra_cuprica] = "Cupric Stone"
				recurso_nombre[idr_piedra_ferrica] = "Ferric Stone"
				recurso_nombre[idr_piedra_sulfatada] = "Sulfated Stone"
				recurso_nombre[idr_plastico] = "Plastic"
				recurso_nombre[idr_sal] = "Salt"
				recurso_nombre[idr_vidrio] = "Glass"
				recurso_nombre[idr_uranio_bruto] = "Raw Uranium"
				recurso_nombre[idr_uranio_empobrecido] = "Depleted Uranium"
				recurso_nombre[idr_uranio_enriquecido] = "Enriched Uranium"
				recurso_nombre[idr_bauxita] = "Bauxite"
				recurso_nombre[idr_alumina] = "Alumina"
				recurso_nombre[idr_aluminio] = "Aluminium"
			#endregion
			#region Terrenos
				terreno_nombre[idt_agua] = "Water"
				terreno_nombre[idt_agua_profunda] = "Deep Water"
				terreno_nombre[idt_agua_salada] = "Salt Water"
				terreno_nombre[idt_agua_salada_profunda] = "Deep Salt Water"
				terreno_nombre[idt_arena] = "Sand"
				terreno_nombre[idt_basalto] = "Basalt"
				terreno_nombre[idt_basalto_sulfatado] = "Sulfated Basalt"
				terreno_nombre[idt_bauxita] = "Bauxite"
				terreno_nombre[idt_ceniza] = "Ash"
				terreno_nombre[idt_hielo] = "Ice"
				terreno_nombre[idt_lava] = "Lava"
				terreno_nombre[idt_nieve] = "Snow"
				terreno_nombre[idt_pared_de_arena] = "Sand Wall"
				terreno_nombre[idt_pared_de_nieve] = "Snow Wall"
				terreno_nombre[idt_pared_de_pasto] = "Grass Wall"
				terreno_nombre[idt_pared_de_piedra] = "Stone Wall"
				terreno_nombre[idt_pasto] = "Grass"
				terreno_nombre[idt_petroleo] = "Oil"
				terreno_nombre[idt_piedra] = "Stone"
				terreno_nombre[idt_piedra_cuprica] = "Cupric stone"
				terreno_nombre[idt_piedra_ferrica] = "Ferric stone"
				terreno_nombre[idt_salar] = "Salt flat"
			#endregion
			variable_struct_set(L, "abrir_en_LAN", "Open in LAN")
			variable_struct_set(L, "activado", "Enabled")
			variable_struct_set(L, "ajustes", "Settings")
			variable_struct_set(L, "aliado", "ALLY")
			variable_struct_set(L, "almacen", "Storage")
			variable_struct_set(L, "almacen_acepta", "Accepts")
			variable_struct_set(L, "almacen_acepta_todo", "Accepts all")
			variable_struct_set(L, "almacen_almacen", "Storage")
			variable_struct_set(L, "almacen_combustion", "Combustion")
			variable_struct_set(L, "almacen_consumiendo", "Consuming")
			variable_struct_set(L, "almacen_de_su_capacidad", "of its capacity")
			variable_struct_set(L, "almacen_entrega", "Delivers")
			variable_struct_set(L, "almacen_entrega_todo", "Delivers all")
			variable_struct_set(L, "almacen_funcionando_al", "Operating at")
			variable_struct_set(L, "almacen_proceso", "Process")
			variable_struct_set(L, "almacen_produciendo", "Producing")
			variable_struct_set(L, "almacen_recursos_disponibles", "Available resources")
			variable_struct_set(L, "almacen_sin_receta", "No Recipe")
			variable_struct_set(L, "almacen_sin_recursos", "No resources")
			variable_struct_set(L, "almacen_total", "Total")
			variable_struct_set(L, "archivo_obsoleto", "Error\n\noutdated file")
			variable_struct_set(L, "autoguardado", "Auto Save")
			variable_struct_set(L, "buscar_servidores_en_LAN", "Search for LAN servers")
			variable_struct_set(L, "campanna_abandonar", "Abandon attack")
			variable_struct_set(L, "campanna_bajo_ataque", "Territory under attack!")
			variable_struct_set(L, "campanna_botin", "Loot")
			variable_struct_set(L, "campanna_capital_enemiga", "Enemy capital")
			variable_struct_set(L, "campanna_ceder", "Surrender territory")
			variable_struct_set(L, "campanna_costo", "Attack cost")
			variable_struct_set(L, "campanna_defender", "Defend")
			variable_struct_set(L, "campanna_derrota", "Our central core has been captured!\nYou Have Lost")
			variable_struct_set(L, "campanna_en_curso", "Attack in progress")
			variable_struct_set(L, "campanna_entrar", "Enter")
			variable_struct_set(L, "campanna_mejora", "Upgrade level")
			variable_struct_set(L, "campanna_mejorar", "Upgrade")
			variable_struct_set(L, "campanna_mision", "Requires territory")
			variable_struct_set(L, "campanna_pasar_turno", "End turn")
			variable_struct_set(L, "campanna_produccion", "Production")
			variable_struct_set(L, "campanna_reiniciar", "Restart campaign")
			variable_struct_set(L, "campanna_requisitos", "Required technologies")
			variable_struct_set(L, "campanna_territorio_enemigo", "Enemy territory")
			variable_struct_set(L, "campanna_turno", "Turn")
			variable_struct_set(L, "campanna_tutorial_abrir", "Mission 1 complete! Every conquered territory will generate resources; use them to research technologies and conquer more. Careful, there are enemies expanding.")
			variable_struct_set(L, "campanna_tutorial_atacar", "Now let's attack mission 2.")
			variable_struct_set(L, "campanna_tutorial_cerrar", "You have everything needed for mission 2. Go back to the planet.")
			variable_struct_set(L, "campanna_tutorial_horno", "Research the Furnace: it smelts bronze, steel and glass.")
			variable_struct_set(L, "campanna_tutorial_rifle", "Research the Rifle: a stronger defense tower.")
			variable_struct_set(L, "campanna_tutorial_turno", "Not enough resources, end the turn to produce more.")
			variable_struct_set(L, "campanna_victoria", "Enemy central core captured! They won't bother us anymore.")
			variable_struct_set(L, "cancelar", "Cancel")
			variable_struct_set(L, "carga", "Load")
			variable_struct_set(L, "cargar_partida", "Load Game")
			variable_struct_set(L, "cargar_plano", "Load Blueprint")
			variable_struct_set(L, "conectando", "Connecting")
			variable_struct_set(L, "conectarse_a", "Connect to")
			variable_struct_set(L, "construir_combinar_liquidos", "Cannot mix liquids")
			variable_struct_set(L, "construir_enemigos_cerca", "Enemies too close!")
			variable_struct_set(L, "construir_hielo_combustible", "On Ice it needs to burn Coal or Incendiary Compound")
			variable_struct_set(L, "construir_ocupado", "Occupied terrain")
			variable_struct_set(L, "construir_recursos_insuficientes", "Insufficient resources")
			variable_struct_set(L, "construir_sobre_agua", "Must be built over water")
			variable_struct_set(L, "construir_sobre_agua_lava", "Must be built over water, oil, lava, or ice")
			variable_struct_set(L, "construir_sobre_lava", "Must be built over lava")
			variable_struct_set(L, "construir_sobre_minerales", "Must be built over minerals")
			variable_struct_set(L, "construir_sobre_minerales_piedra", "Must be built over minerals, stone, or sand")
			variable_struct_set(L, "construir_sobre_salar", "Cannot be built on a salt flat")
			variable_struct_set(L, "construir_terreno_hielo", "Terrain is too unstable")
			variable_struct_set(L, "construir_terreno_invalido", "Invalid terrain")
			variable_struct_set(L, "construir_zona_enemigos", "Enemy spawn zone")
			variable_struct_set(L, "continuar", "Continue")
			variable_struct_set(L, "controles", "Controls")
			variable_struct_set(L, "cuevas", "Caves")
			variable_struct_set(L, "desactivado", "Disabled")
			variable_struct_set(L, "descargar_para_jugar_en_LAN", "Download to play on LAN")
			variable_struct_set(L, "desierto", "Desert")
			variable_struct_set(L, "dificil", "Hard")
			variable_struct_set(L, "dificultad", "Difficulty")
			variable_struct_set(L, "editar_desde_adentro", "Edit from inside")
			variable_struct_set(L, "editor_Reemplazar", "Replace")
			variable_struct_set(L, "editor_activar_oleadas", "Activate waves")
			variable_struct_set(L, "editor_add", "Add")
			variable_struct_set(L, "editor_add_contorno", "Add outline of")
			variable_struct_set(L, "editor_add_manchas", "Add patches of")
			variable_struct_set(L, "editor_add_text", "Add text")
			variable_struct_set(L, "editor_al_rededor", "Around")
			variable_struct_set(L, "editor_amplitud", "amplitude")
			variable_struct_set(L, "editor_apertura", "Opening")
			variable_struct_set(L, "editor_aplanar", "Flatten")
			variable_struct_set(L, "editor_aplanar_con", "Flatten with")
			variable_struct_set(L, "editor_automata", "Automaton")
			variable_struct_set(L, "editor_bioma", "Biome")
			variable_struct_set(L, "editor_borde", "Borders")
			variable_struct_set(L, "editor_borrar_menas", "Clear ore veins")
			variable_struct_set(L, "editor_cambiar_base", "Change base position")
			variable_struct_set(L, "editor_cambiar_oleadas", "Enable / Disable waves")
			variable_struct_set(L, "editor_cambiar_zona", "Change enemy spawn zone")
			variable_struct_set(L, "editor_carga_inicial", "Initial load")
			variable_struct_set(L, "editor_cargar", "Load map")
			variable_struct_set(L, "editor_cierre", "Closing")
			variable_struct_set(L, "editor_clic", "Left click to")
			variable_struct_set(L, "editor_clic_aplicar", "Click to apply")
			variable_struct_set(L, "editor_con", "with")
			variable_struct_set(L, "editor_configuracion", "Configuration")
			variable_struct_set(L, "editor_contorno", "Outline")
			variable_struct_set(L, "editor_cualquiera", "any")
			variable_struct_set(L, "editor_de", "of")
			variable_struct_set(L, "editor_del_islas", "Remove islands")
			variable_struct_set(L, "editor_del_manchas", "Remove patches of")
			variable_struct_set(L, "editor_del_tiempo", "of the time")
			variable_struct_set(L, "editor_desactivar_oleadas", "Deactivate waves")
			variable_struct_set(L, "editor_cronometro", "Timer")
			variable_struct_set(L, "editor_edificios_disponibles", "Buildings availables")
			variable_struct_set(L, "editor_editar_mapa", "Edit map")
			variable_struct_set(L, "editor_el", "the")
			variable_struct_set(L, "editor_eliminar_objetivo", "Delete objective")
			variable_struct_set(L, "editor_generar_terreno", "Generate terrain")
			variable_struct_set(L, "editor_guardar", "Save map")
			variable_struct_set(L, "editor_ignorar", "Ignore")
			variable_struct_set(L, "editor_intentos", "attempts")
			variable_struct_set(L, "editor_iteraciones", "iterations")
			variable_struct_set(L, "editor_luego_de", "after")
			variable_struct_set(L, "editor_manchas", "Terrain patches")
			variable_struct_set(L, "editor_marcar_tiles", "Mark tiles")
			variable_struct_set(L, "editor_mas_pequenas", "smaller than")
			variable_struct_set(L, "editor_menas", "Resource veins")
			variable_struct_set(L, "editor_mostrar", "show")
			variable_struct_set(L, "editor_mover_a", "Move to")
			variable_struct_set(L, "editor_mover_camara", "Move camera")
			variable_struct_set(L, "editor_multiplicador_vida", "Enemy health multiplier")
			variable_struct_set(L, "editor_next", "next")
			variable_struct_set(L, "editor_nucleo", "Prepare core")
			variable_struct_set(L, "editor_nucleo_borde", "% from the edge, enemies at")
			variable_struct_set(L, "editor_nucleo_recursos", "reachable copper, iron and coal tiles (0: ground route to enemies)")
			variable_struct_set(L, "editor_nuevo_objetivo", "Objective name")
			variable_struct_set(L, "editor_objetivo", "Objective")
			variable_struct_set(L, "editor_objetivos", "Objectives")
			variable_struct_set(L, "editor_piedra_fondo", "change the background stone")
			variable_struct_set(L, "editor_prev", "prev")
			variable_struct_set(L, "editor_primera_ronda", "First wave time")
			variable_struct_set(L, "editor_reemplazar", "replace")
			variable_struct_set(L, "editor_rellenar", "Fill")
			variable_struct_set(L, "editor_repetir", "repeat")
			variable_struct_set(L, "editor_ruido", "Noise")
			variable_struct_set(L, "editor_seed", "Seed")
			variable_struct_set(L, "editor_segundos", "s")
			variable_struct_set(L, "editor_siguiente_ronda", "Time between waves")
			variable_struct_set(L, "editor_size", "of size")
			variable_struct_set(L, "editor_size_map", "Map size")
			variable_struct_set(L, "editor_sobre", "on")
			variable_struct_set(L, "editor_spawn_borde", "% from the opposite edge,")
			variable_struct_set(L, "editor_texto_victoria", "Victory text")
			variable_struct_set(L, "editor_veces", "times per 10,000 tiles")
			variable_struct_set(L, "enciclopedia_aerea", "Air unit")
			variable_struct_set(L, "enciclopedia_combustible", "Combustable for")
			variable_struct_set(L, "enciclopedia_consejos", "Advices")
			variable_struct_set(L, "enciclopedia_construir", "Build")
			variable_struct_set(L, "enciclopedia_consume", "Consumes")
			variable_struct_set(L, "enciclopedia_coste_construccion", "Construction cost")
			variable_struct_set(L, "enciclopedia_edificios", "Buildings")
			variable_struct_set(L, "enciclopedia_inutil", "Not useful in the core")
			variable_struct_set(L, "enciclopedia_investigar", "Investigate")
			variable_struct_set(L, "enciclopedia_necesario_para_construir", "Required to build")
			variable_struct_set(L, "enciclopedia_necesario_para_producir", "Required to produce")
			variable_struct_set(L, "enciclopedia_produce", "Produces")
			variable_struct_set(L, "enciclopedia_producido_en", "Produced in")
			variable_struct_set(L, "enciclopedia_recursos", "Resources")
			variable_struct_set(L, "enciclopedia_size", "Size")
			variable_struct_set(L, "enciclopedia_tecnologia", "Technology")
			variable_struct_set(L, "enciclopedia_unidades", "Units")
			variable_struct_set(L, "enciclopedia_usado_en", "Used in")
			variable_struct_set(L, "enciclopedia_vida", "Max health")
			variable_struct_set(L, "enemigo", "Enemy")
			variable_struct_set(L, "energia_consumida", "Energy consumed")
			variable_struct_set(L, "energia_perdida", "Energy lost")
			variable_struct_set(L, "energia_producida", "Energy produced")
			variable_struct_set(L, "fabricando", "Building")
			variable_struct_set(L, "facil", "Easy")
			variable_struct_set(L, "falta_tecnologia", "Technology missing")
			variable_struct_set(L, "flujo_almacenado", "Stored")
			variable_struct_set(L, "flujo_consumo", "Consumption")
			variable_struct_set(L, "flujo_flujo", "Pipeline")
			variable_struct_set(L, "flujo_generacion", "Generation")
			variable_struct_set(L, "flujo_liquido", "liquid")
			variable_struct_set(L, "flujo_sin_liquido", "No liquids")
			variable_struct_set(L, "game_activar", "Activate")
			variable_struct_set(L, "game_creando_dron", "Creating")
			variable_struct_set(L, "game_enciclopedia", "Encyclopedia")
			variable_struct_set(L, "game_first_wave", "for the first wave")
			variable_struct_set(L, "game_limite_dron", "Drone limit reached")
			variable_struct_set(L, "game_next_wave", "for the next wave")
			variable_struct_set(L, "game_producira", "Will produce")
			variable_struct_set(L, "game_puerto_carga", "Connects to another Cargo Port")
			variable_struct_set(L, "game_vincular_procesador", "Links with any building")
			variable_struct_set(L, "guardado", "Saved")
			variable_struct_set(L, "guardar", "Save")
			variable_struct_set(L, "guardar_plano", "Save Blueprint")
			variable_struct_set(L, "hotkey", "hotkey")
			variable_struct_set(L, "islas", "Islands")
			variable_struct_set(L, "jugador_ia", "AI")
			variable_struct_set(L, "jugadores", "Players")
			variable_struct_set(L, "marcar_objetivo", "Set objetive")
			variable_struct_set(L, "medio", "Medium")
			variable_struct_set(L, "menu_cargar_escenario", "Load Map")
			variable_struct_set(L, "menu_claves", "Sandbox")
			variable_struct_set(L, "menu_editor", "Editor")
			variable_struct_set(L, "menu_grabaciones", "Recordings")
			variable_struct_set(L, "menu_grabar", "Record")
			variable_struct_set(L, "menu_hexdustry", "HEXDUSTRY")
			variable_struct_set(L, "menu_html", "Reduced performance in HTML5")
			variable_struct_set(L, "menu_juego_rapido", "Quick Game")
			variable_struct_set(L, "menu_mapa", "MAP")
			variable_struct_set(L, "menu_mision", "Mission")
			variable_struct_set(L, "menu_modo_infinito", "Infinite mode")
			variable_struct_set(L, "menu_modo_misiones", "Mission mode")
			variable_struct_set(L, "menu_modo_oleadas", "Wave mode")
			variable_struct_set(L, "menu_nivel_ia", "AI level")
			variable_struct_set(L, "menu_numero_oleadas", "Number of waves")
			variable_struct_set(L, "menu_precio_tecnologia", "Technology Price")
			variable_struct_set(L, "menu_sin_archivos", "No scenarios yet")
			variable_struct_set(L, "menu_sin_blueprints", "No blueprints yet")
			variable_struct_set(L, "menu_sin_grabaciones", "No recordings")
			variable_struct_set(L, "menu_sin_limite", "No limit")
			variable_struct_set(L, "menu_size_little", "Little")
			variable_struct_set(L, "menu_size_medium", "Medium")
			variable_struct_set(L, "menu_size_large", "Large")
			variable_struct_set(L, "menu_size_huge", "Huge")
			variable_struct_set(L, "menu_tiempo_limite", "Time limit")
			variable_struct_set(L, "menu_tutorial", "Campaign")
			variable_struct_set(L, "misil_listo", "ready")
			variable_struct_set(L, "mision_enemigos", "waves of enemies")
			variable_struct_set(L, "mision_tiempo", "Time remaining")
			variable_struct_set(L, "mision_tiempo_agotado", "Time is up")
			variable_struct_set(L, "modo_ia", "AI MODE")
			variable_struct_set(L, "modulo_aturdir", "33% longer stun duration")
			variable_struct_set(L, "modulo_cadencia", "30% higher fire rate")
			variable_struct_set(L, "modulo_canalizar", "Channels 50% faster")
			variable_struct_set(L, "modulo_dmg", "30% more damage")
			variable_struct_set(L, "modulo_edificio_con_modulo", "This building already has a module")
			variable_struct_set(L, "modulo_edificio_sin_modulo", "This building does not accept modules")
			variable_struct_set(L, "modulo_extraccion", "40% faster extraction speed")
			variable_struct_set(L, "modulo_mas_liquido", "Produces 20% more")
			variable_struct_set(L, "modulo_menos_electricidad", "25% less power consumption")
			variable_struct_set(L, "modulo_menos_liquido", "25% less consumption of")
			variable_struct_set(L, "modulo_nuclear", "Automatically shuts down the plant if it runs out of water")
			variable_struct_set(L, "modulo_nucleo", "Increases the maximum number of allied drones of each type by 2")
			variable_struct_set(L, "modulo_produccion", "Produces 30% faster")
			variable_struct_set(L, "modulo_reparadora", "Repairs 20% faster")
			variable_struct_set(L, "modulo_sal", "Extracts 50% more")
			variable_struct_set(L, "modulo_sin_edificio", "Requires a building")
			variable_struct_set(L, "multijugador", "Multiplayer")
			variable_struct_set(L, "nieve", "Snow")
			variable_struct_set(L, "no_se_puede_vaciar", "Cannot empty\nSome buildings still force")
			variable_struct_set(L, "nuevo_archivo", "New file")
			variable_struct_set(L, "pausa", "P A U S E")
			variable_struct_set(L, "pausa_UI", "Hide interface")
			variable_struct_set(L, "pausa_animacion", "Terrain animations")
			variable_struct_set(L, "pausa_audio", "SOUND")
			variable_struct_set(L, "pausa_continuar", "Continue")
			variable_struct_set(L, "pausa_graficos", "GRAPHICS")
			variable_struct_set(L, "pausa_humo", "Smoke")
			variable_struct_set(L, "pausa_iluminacion", "Lighting")
			variable_struct_set(L, "pausa_info", "Additional information")
			variable_struct_set(L, "pausa_interfaz", "INTERFACE")
			variable_struct_set(L, "pausa_musica", "Music")
			variable_struct_set(L, "pausa_partida", "GAME")
			variable_struct_set(L, "pausa_red_electrica", "Power grid")
			variable_struct_set(L, "pausa_sonido", "Sound effects")
			variable_struct_set(L, "personalizado", "Custom")
			variable_struct_set(L, "praderas", "Grasslands")
			variable_struct_set(L, "presiona_tecla", "PRESS ANY KEY")
			variable_struct_set(L, "procesador_add", "Add")
			variable_struct_set(L, "procesador_borrar", "Delete")
			variable_struct_set(L, "procesador_cargar", "Load code")
			variable_struct_set(L, "procesador_clonar", "Clone")
			variable_struct_set(L, "procesador_continue", "Continue")
			variable_struct_set(L, "procesador_control", "Control")
			variable_struct_set(L, "procesador_draw", "Draw")
			variable_struct_set(L, "procesador_from", "from")
			variable_struct_set(L, "procesador_guardar", "Save code")
			variable_struct_set(L, "procesador_if", "If")
			variable_struct_set(L, "procesador_into_value_of_cell", "into the value in the cell")
			variable_struct_set(L, "procesador_jump", "jump to line")
			variable_struct_set(L, "procesador_next_step", "Next instruction")
			variable_struct_set(L, "procesador_of", "of")
			variable_struct_set(L, "procesador_set", "Set")
			variable_struct_set(L, "procesador_subir", "Move up")
			variable_struct_set(L, "procesador_to", "to")
			variable_struct_set(L, "procesador_to_set", "to set")
			variable_struct_set(L, "procesador_to_value_of_cell", "to the value in the cell")
			variable_struct_set(L, "procesador_vincular", "Link buildings")
			variable_struct_set(L, "procesador_write", "Write")
			variable_struct_set(L, "puerto_carga_a", "to")
			variable_struct_set(L, "puerto_carga_de", "from")
			variable_struct_set(L, "puerto_carga_llevar", "Take")
			variable_struct_set(L, "puntaje", "Score")
			variable_struct_set(L, "puntaje_economia", "Economy")
			variable_struct_set(L, "puntaje_territorio", "Territory")
			variable_struct_set(L, "puntaje_total", "Total")
			variable_struct_set(L, "puntaje_tu", "You")
			variable_struct_set(L, "recursos_obtenidos", "Resources obtained")
			variable_struct_set(L, "red_bateria", "Battery")
			variable_struct_set(L, "red_consumo", "Consumption")
			variable_struct_set(L, "red_energia", "energy")
			variable_struct_set(L, "red_generacion", "Generation")
			variable_struct_set(L, "red_perdida", "Cable loss")
			variable_struct_set(L, "red_red", "Grid")
			variable_struct_set(L, "salir", "Exit")
			variable_struct_set(L, "server_desconectado", "Connection to the server has been lost")
			variable_struct_set(L, "server_error_nombre", "Error\n\nYour name: \"{0}\" is already in use on this server")
			variable_struct_set(L, "server_error_lleno", "Error\n\nServer filled")
			variable_struct_set(L, "server_expulsado", "You have been kicked from the server")
			variable_struct_set(L, "server_jugador_desconectado", "{0} has disconnected")
			variable_struct_set(L, "server_jugador_expulsado", "{0} has been kicked")
			variable_struct_set(L, "server_jugador_ido", "{0} has left")
			variable_struct_set(L, "server_jugador_unido", "{0} has joined")
			variable_struct_set(L, "server_muerto", "The server has been closed")
			variable_struct_set(L, "conexion_inestable", "Unstable connection")
			variable_struct_set(L, "show_menu_invertir", "Invert")
			variable_struct_set(L, "show_menu_ningun_liquido", "No liquid")
			variable_struct_set(L, "show_menu_receta", "Recipe")
			variable_struct_set(L, "show_menu_unidad", "Unit")
			variable_struct_set(L, "tiempo", "Time")
			variable_struct_set(L, "vaciar", "Empty")
			variable_struct_set(L, "volver", "Back")
			variable_struct_set(L, "win_defensa_derrota", "Territory lost")
			variable_struct_set(L, "win_defensa_victoria", "Territory defended!")
			variable_struct_set(L, "win_derrota", "Defeat")
			variable_struct_set(L, "win_dmg_causado", "Damage dealt")
			variable_struct_set(L, "win_dmg_curado", "Damage healed")
			variable_struct_set(L, "win_dmg_recibido", "Damage taken")
			variable_struct_set(L, "win_drones", "Drones built")
			variable_struct_set(L, "win_drones_perdidos", "Drones lost")
			variable_struct_set(L, "win_edificios", "Buildings constructed")
			variable_struct_set(L, "win_edificios_destruidos", "Buildings destroyed")
			variable_struct_set(L, "win_edificios_perdidos", "Buildings lost")
			variable_struct_set(L, "win_enemigo_derrota", "The enemy held out")
			variable_struct_set(L, "win_enemigo_victoria", "Territory taken from the enemy!")
			variable_struct_set(L, "win_enemigos", "Enemies eliminated")
			variable_struct_set(L, "win_militar", "Military")
			variable_struct_set(L, "win_misiones", "Objectives completed")
			variable_struct_set(L, "win_reintentar", "Retry")
			variable_struct_set(L, "win_salir", "Return to menu")
			variable_struct_set(L, "win_seguir_jugando", "Continue playing?")
			variable_struct_set(L, "win_tecnologias", "Technologies researched")
			variable_struct_set(L, "win_tiempo", "Time")
			variable_struct_set(L, "win_victoria", "Victory")
		}
		else if idioma = IDIOMA_ESPANOL{
			CONTROL_NOMBRE = ["Izquierda", "Derecha", "Arriba", "Abajo", "Pausa", "Menú", "Activar Sonido", "Activar Oleadas", "Esconder Interfaz", "Mostrar Información", "Mostrar vectores", "Enciclopedia", "Rotar edificio", "Reconstruir edificios", "Mostrar Redes", "Mostrar Flujos", "Crear Planos", "Ver Jugadores"]
			categoria_nombre[0] = "Transporte"
			categoria_nombre[1] = "Extracción"
			categoria_nombre[2] = "Producción"
			categoria_nombre[3] = "Electricidad"
			categoria_nombre[4] = "Líquidos"
			categoria_nombre[5] = "Defensa"
			categoria_nombre[6] = "Lógica"
			categoria_nombre[7] = "Drones"
			#region Consejos
				consejos_nombre = ["Control de Cámara", "Construcción", "Redes Eléctricas", "Tuberías", "Procesadores", "Uranio", "Balance de Energía", "Cinta en Círculos", "Generador Lejano", "Pérdidas en Cables", "Horno sin Combustible", "Cinta Bloqueada", "Elegir un Líquido", "Planta sin Refrigeración", "Producir Módulos", "Reconstruir Edificios", "Dron Mula", "Primer Procesador", "Recursos sin Uso en el Núcleo", "Drones Acuáticos", "El Clima", "Combustible Nuclear", "Depósito Agotado", "Agua Salada", "Refinería de Petróleo", "Enemigos en Expansión", "Imperio Enemigo", "Capital Enemiga"]
				consejos_texto = [[
					"Los controles de cámara se puede modificar en el menú de controles",
					$"Accede al menú presionando Escape -> Controles",
					$"{chr(CONTROL_LEFT)}{chr(CONTROL_RIGHT)}{chr(CONTROL_UP)}{chr(CONTROL_DOWN)} para desplazar la cámara.",
					$"{chr(CONTROL_LEFT)}{chr(CONTROL_RIGHT)}{chr(CONTROL_UP)}{chr(CONTROL_DOWN)} + Shift Izquierdo para desplazar rápido.",
					$"Rueda del Mouse + Control Izquierdo para aplicar zoom.",
					$"{chr(CONTROL_HIDEUI)} para ocultar/mostrar la interfaz."
				],[
					"Clic Derecho sobre un edificio para destruirlo.",
					"Clic Derecho sobre terreno libre para abrir el menú de construcción.",
					$"Rueda del Mouse o {chr(CONTROL_ROTAR)} para rotar el edificio.",
					"Clic Izquierdo para construir.",
					"Mantén Clic Izquierdo para arrastrar la construcción de Cintas Transportadoras, Tuberías, Nodos Eléctricos y Muros.",
					"Algunos edificios requieren terreno especial para ser construidos.",
					$"{chr(CONTROL_ROTAR)} para invertir la dirección de un "
				],[
					"Las redes eléctricas permiten Producir, Transportar, Almacenar y Consumir energía entre varios edificios.",
					"Los edificios que Producen energía son:",
					"Los edificios que Transportan energía son:",
					"Los edificios que Almacenan energía son:",
					"Los edificios que Consumen energía son:",
					$"Si una red genera más de {ENERGIA_LIBRE}, sus cables desperdician parte del exceso. Cuantos más cables tiene, más se pierde; las torres no cuentan."
				],[
					"Las redes de tuberías permiten mover líquidos entre edificios.",
					"Los líquidos se puede producir en algunos edificios o extraer con",
					"Luego puede ser transportados mediante",
					"También pueden ser almacenados en",
					"Hay varios líquidos distintos y estos no deben mezclarse entre sí.",
					"Los siguientes edificios usan "
				],[
					"permiten programar una secuencia de instrucciones que se ejecutan cuando hay energía",
					"Además se pueden vincular a otros edificios para leer datos de ellos o controlarlos",
					"Las instrucciones disponibles son",
					"permiten escribir en un mensaje de salida del",
					"permite almacenar hasta 64 valores",
					"permite dibujar basado en las instrucciones dadas por los procesadores",
				],[
					"El ",
					" se extrae directamente usando un ",
					"Este es útil para construir",
					"Y como utilizado en",
					"Luego se puede procesar en ",
					"para separar el ",
					"del",
					"Estas variantes se pueden usar como reemplazo del ",
					"Además el ",
					" sirve para",
					"Producir energía en ",
					"Producir Armas Nucleares en ",
					"Enriquecer Uranio en "
				],[
					"Cuando una red consume más energía de la que produce, todos sus edificios trabajan más lento. Cuando produce de más, el excedente se desperdicia, a menos que lo guardes en Baterías."
				],[
					"Una cinta que pasa junto a un edificio recoge lo que este produce. Si esa misma línea termina en el edificio, los recursos vuelven a él y pueden bloquearla. Cambia el recorrido o usa una Cinta Transportadora Reforzada, que solo recibe desde atrás."
				],[
					"Un generador lejos del Núcleo es más difícil de defender. Los enemigos aéreos pueden atacarlo y prefieren los generadores a las fábricas. Protégelo con torres o constrúyelo más cerca."
				],[
					$"Los cables de una red que genera más de {ENERGIA_LIBRE} desperdician parte del exceso. Usa menos cables, conéctala con Torres de Alta Tensión o divídela en varias redes."
				],[
					"Un Horno necesita combustible para trabajar, además de los materiales. Llévale Carbón o Compuesto Incendiario."
				],[
					"Si el edificio al final de una cinta no acepta un recurso, toda la línea se detiene. Desvíalo antes con un Selector hacia un edificio que lo use."
				],[
					"Esta tubería toca sistemas con líquidos distintos, que no se pueden mezclar. " + (DEVISE ? "Antes de construirla, gira la Rueda del Mouse para elegir a cuál conectarla." : "Antes de confirmarla, toca en el círculo el líquido al que conectarla.")
				],[
					"Mientras quema combustible, una Planta Nuclear necesita Agua sin interrupción. Si le falta, por ejemplo porque su bomba se quedó sin energía, pierde vida sin parar y al destruirse explota arrasando todo a su alrededor. Asegura la energía de sus bombas y guarda Agua en Depósitos."
				],[
					"Dos Ensambladoras construidas una junto a la otra se enlazan y producen Módulos con Electrónicos, Plástico y Baterías. Si solo quieres Electrónicos, déjalas separadas."
				],[
					"Los edificios destruidos se pueden recuperar. " + (DEVISE ? $"Mantén {chr(CONTROL_REPARAR)} para verlos y haz Clic Izquierdo sobre cada uno para reconstruirlo, o Clic Derecho para descartarlo." : "Elige la herramienta de reconstruir para verlos y toca cada uno para levantarlo de nuevo.")
				],[
					"La Mula transporta recursos, pero necesita órdenes. Construye un Puerto de Carga e indícale qué recurso llevar y entre qué edificios. Luego selecciona la Mula y " + (DEVISE ? "haz Clic Derecho sobre el Puerto para vincularla." : "toca el Puerto para vincularla.")
				],[
					"Haz clic en el Procesador para añadirle instrucciones y vincularlo a los edificios que quieras leer o controlar. Solo funciona si está conectado a una red con energía."
				],[
					"La Arena, la Piedra, el Carbón, el Compuesto Incendiario y el Azufre no sirven para construir ni investigar, así que no tiene sentido llevarlos al Núcleo. Envíalos a los edificios que los usan."
				],[
					"Una fábrica de drones junto al agua también puede construir drones acuáticos: el Barco en la Fábrica de Drones y el Destructor en la Fábrica de Drones Grande. Solo se mueven por agua."
				],[
					"El clima cambia cada pocos minutos. Con lluvia o tormenta llega menos luz, así que los Paneles Solares y las Bombas de Evaporación rinden menos. En praderas y nieve, el Extractor Atmosférico da más Agua. En el desierto, las torres y los drones alcanzan la mitad de distancia."
				],[
					"El Uranio Bruto hay que purificarlo antes de usarlo como combustible. Llévalo a una Refinería de Metales con Ácido: cerca de 1 de cada 100 sale como Uranio Enriquecido, el que quema la Planta Nuclear, y el resto como Uranio Empobrecido."
				],[
					"Los depósitos superficiales de Cobre, Hierro y Carbón se agotan. En cambio, un Taladro Eléctrico sobre Piedra Cúprica o Férrica extrae sin límite: tritura esa piedra y lleva la arena a una Refinería de Metales para obtener Cobre o Hierro."
				],[
					"El Agua Salada no sirve en los edificios que piden Agua, como las Turbinas o las Fábricas de Concreto. Pásala antes por una Planta Desalinizadora, que además produce Sal."
				],[
					"Haz clic en la Refinería y mueve la barra para regular la temperatura: al mínimo solo produce Azufre, a la mitad solo Plástico y al máximo solo Compuesto Incendiario. En los puntos intermedios produce una mezcla."
				],[
					""
				],[
					"Los territorios rojos pertenecen al imperio enemigo, que quiere quedarse con todo el planeta. Cada turno ocupa un territorio más y, cuando llegue a los tuyos, los atacará."
				],[
					"Esta es la capital del imperio enemigo. Si la conquistas, derrotarás a todo su imperio de una vez."
				]]
			#endregion
			#region Drones
				dron_descripcion[idd_arana] = "Dispara un láser a los enemigos cercanos"
				dron_descripcion[idd_barco] = "Dispara artillería, solo puede desplazarse desde el agua"
				dron_descripcion[idd_bombardero] = "Vuela sobre sus enemigos soltando devastadores explosivos en línea recta"
				dron_descripcion[idd_destructor] = "Básicamente es una batería de artillería pesada que ataca desde el mar. No ataca unidades aéreas"
				dron_descripcion[idd_helicoptero] = "Unidad aerea superior, dispara a distancia"
				dron_descripcion[idd_kamikaze] = "Se acerca a su objetivo y explota infligiendo daño"
				dron_descripcion[idd_minero] = "Mina recursos en el mapa y los lleva a un Almacén cercano"
				dron_descripcion[idd_mula] = "Transporta recursos entre Puertos de Carga"
				dron_descripcion[idd_reconstructor] = "Reconstruye edificios destruidos"
				dron_descripcion[idd_reparador] = "Repara los edificios dañados"
				dron_descripcion[idd_tanque] = "Unidad de asedio superior, dispara explosivos dañando todo a su alrededor"
				dron_descripcion[idd_titan] = "Unidad terrestre máxima, dispara una ráfaga de explosivos de largo alcance. No ataca unidades aéreas"
				dron_nombre[idd_arana] = "Araña"
				dron_nombre[idd_barco] = "Barco"
				dron_nombre[idd_bombardero] = "Bombardero"
				dron_nombre[idd_destructor] = "Destructor"
				dron_nombre[idd_helicoptero] = "Helicóptero"
				dron_nombre[idd_kamikaze] = "Kamikaze"
				dron_nombre[idd_minero] = "Minero"
				dron_nombre[idd_mula] = "Mula"
				dron_nombre[idd_reconstructor] = "Reconstructor"
				dron_nombre[idd_reparador] = "Reparador"
				dron_nombre[idd_tanque] = "Tanque"
				dron_nombre[idd_titan] = "Titán"
			#endregion
			#region Edificios
				edificio_descripcion[id_nucleo] = "Es el centro de mando, aquí se almacenan todos los recursos y debes protegerlo a toda costa"
				edificio_descripcion[id_antena] = "Envía y recibe información del Procesador a una frecuencia específica"
				edificio_descripcion[id_taladro] = "Permite minar Cobre, Hierro y Carbón. Puede potenciarse con Lubricante"
				edificio_descripcion[id_cinta_transportadora] = "Mueve recursos de un lugar a otro"
				edificio_descripcion[id_cinta_reforzada] = "Cinta Transportadora más resistente que solo recibe recursos desde atrás o desde otra cinta reforzada"
				edificio_descripcion[id_cinta_rapida_reforzada] = "Cinta Rápida más resistente que solo recibe recursos desde atrás o desde otra cinta reforzada"
				edificio_descripcion[id_enrutador] = "Distribuye recursos en tres direcciones"
				edificio_descripcion[id_selector] = "Permite el paso de un recurso específico mientras desvía al resto a los lados"
				edificio_descripcion[id_overflow] = "Desvía los recursos a los lados una vez que no haya espcio adelante"
				edificio_descripcion[id_tunel] = "Conecta bajo tierra con otro Túnel para pasar recursos entre ellos"
				edificio_descripcion[id_horno] = "Utiliza algún combustible y materias primas para producir Bronce, Acero, Vidrio y Aluminio"
				edificio_descripcion[id_taladro_electrico] = "Taladro mejorado que extrae Piedra y Arena del suelo pero consume energía. Puede potenciarse con Lubricante"
				edificio_descripcion[id_triturador] = "Tritura cada tipo de Piedra para hacerla su propia Arena, la Piedra Sulfatada para obtener Azufre y la Bauxita para obtener Alumina. El Lubricante lo acelera"
				edificio_descripcion[id_generador] = "Genera energía utlizando algún combustible"
				edificio_descripcion[id_cable] = "Conecta edificios cercanos a la red de energía"
				edificio_descripcion[id_bateria] = "Almacena el excedente de energía para usarlo más tarde"
				edificio_descripcion[id_panel_solar] = "Genera energía limpia del sol"
				edificio_descripcion[id_bomba_hidraulica] = "Extrae líquidos del terreno usando energía. Sobre Hielo saca Agua, pero además tiene que quemar Carbón o Compuesto Incendiario"
				edificio_descripcion[id_tuberia] = "Conecta estructuras para llevar líquidos entre ellas"
				edificio_descripcion[id_tunel_salida] = "Conecta bajo tierra con otro Túnel para pasar recursos entre ellos"
				edificio_descripcion[id_energia_infinita] = "Genera energía a partir de magia"
				edificio_descripcion[id_cinta_rapida] = "Versión mejorada de la Cinta Transportadora que permite transportar más rápido"
				edificio_descripcion[id_torre_basica] = "Defensa simple, puede disparar Cobre, Hierro o Plástico"
				edificio_descripcion[id_rifle] = "Defensa perforadora que dispara Bronce, Acero o Uranio"
				edificio_descripcion[id_lanzallamas] = "Utiliza recursos combustibles para quemar a los enemigos. Puede ser potenciado con Petróleo"
				edificio_descripcion[id_planta_quimica] = "Produce y procesa varios recursos relacionados al Ácido"
				edificio_descripcion[id_laser] = "Dispara un láser constante cuyo daño depende de la cantidad de energía disponible"
				edificio_descripcion[id_deposito] = "Almacena grandes cantidades de líquidos"
				edificio_descripcion[id_liquido_infinito] = "Genera el líquido a elección a partir de magia"
				edificio_descripcion[id_turbina] = "Genera energía a partir de algún combustible y Agua"
				edificio_descripcion[id_refineria_de_metales] = "Refina la Arena Cúprica, Férrica o Uranio Bruto usando Ácido"
				edificio_descripcion[id_fabrica_de_drones] = "Fabrica drones pequeños utilizando recursos y energía"
				edificio_descripcion[id_recurso_infinito] = "Genera recursos a partir de magia"
				edificio_descripcion[id_bomba_de_evaporacion] = "Extrae lentamente Agua por evaporación"
				edificio_descripcion[id_horno_de_lava] = "Similar al horno normal, pero utiliza el calor de la Lava para fundir más rápido"
				edificio_descripcion[id_generador_geotermico] = "Genera energía a partir de evaporar Agua, debe ser construido sobre Lava"
				edificio_descripcion[id_taladro_de_explosion] = "Utiliza Explosivos para extraer un recurso de cada terreno minable en su área"
				edificio_descripcion[id_muro] = "Bloquea disparos de los enemigos mientras deja pasar los de tus defensas"
				edificio_descripcion[id_puerto_de_carga] = $"Añade hasta {PUERTO_CARGA_INSTRUCCIONES} instrucciones de transporte para los drones Mulas"
				edificio_descripcion[id_ensambladora] = "Utiliza Cobre y Plástico para producir Electrónicos"
				edificio_descripcion[id_planta_nuclear] = "Consume Uranio Enriquecido y mucha Agua para generar mucha energía"
				edificio_descripcion[id_torre_de_alta_tension] = "Conecta redes eléctricas a largas distancias"
				edificio_descripcion[id_perforadora_de_petroleo] = "Produce Petróleo a cambio de bastante energía"
				edificio_descripcion[id_mortero] = "Dispara Explosivos a largo alcance. Puede ser mejorado con Compuesto Incendiario. No ataca unidades aéreas"
				edificio_descripcion[id_procesador] = "Procesa instrucciones lógicas"
				edificio_descripcion[id_mensaje] = "Permite escribir mensajes"
				edificio_descripcion[id_memoria] = "Permite almacenar hasta 128 datos"
				edificio_descripcion[id_torre_reparadora] = "Repara los edificios cercanos usando energía"
				edificio_descripcion[id_tuberia_subterranea] = "Conecta redes de líquidos por debajo tierra"
				edificio_descripcion[id_onda_de_choque] = "Carga y libera una gran onda de choque que daña y ralentiza a todos los enemigos en su rango"
				edificio_descripcion[id_muro_reforzado] = "Versión mejorada del Muro, más duro y mejor"
				edificio_descripcion[id_silo_de_misiles] = "Permite la creación y lanzamiento de misiles"
				edificio_descripcion[id_planta_de_enriquecimiento] = "Permite reciclar el Uranio consumiendo grandes cantidades de Agua y energía"
				edificio_descripcion[id_almacen] = "Almacena y distribuye recursos para usarlos más tarde"
				edificio_descripcion[id_fabrica_de_concreto] = "Fabrica concreto a partir de Piedra, Agua y cualquier tipo de Arena"
				edificio_descripcion[id_pantalla] = "Permite dibujar imágenes enviadas desde un procesador"
				edificio_descripcion[id_refineria_de_petroleo] = "Mediante la destilación fraccionada permite extraer Plástico, Compuesto Incendiario y Azufre del Petróleo"
				edificio_descripcion[id_planta_de_reciclaje] = "Permite reciclar parte de los recursos de los enemigos y edificios destruidos cercanos"
				edificio_descripcion[id_planta_desalinizadora] = "Purifica el Agua Salada para extraer Sal y el Agua dulce"
				edificio_descripcion[id_extractor_atmosferico] = "Extrae Agua de la atmósfera, ideal para terrenos donde no es fácil obtenerla"
				edificio_descripcion[id_cruce] = "Permite realizar conexiones de cintas transportadoras que se crucen"
				edificio_descripcion[id_modulo] = "Mejora las características de algún edificio"
				edificio_descripcion[id_fabrica_de_drones_grande] = "Permite fabricar drones más grandes usando Ácido"
				edificio_descripcion[id_cinta_grande] = "Transporta drones entre fábricas"
				edificio_descripcion[id_mina] = "Se coloca en un sitio y explota cuando los enemigos terrestres pasan encima"
				edificio_descripcion[id_fabrica_de_lubricante] = "Crea Lubricante a partir del Petróleo, útil para acelerar taladros y torres"
				edificio_descripcion[id_horno_electrico] = "Funde Cobre, Hierro, Arena o Alumina utilizando grandes cantidades de energía"
				edificio_nombre[id_almacen] = "Almacén"
				edificio_nombre[id_antena] = "Antena"
				edificio_nombre[id_bateria] = "Batería"
				edificio_nombre[id_bomba_de_evaporacion] = "Bomba de Evaporación"
				edificio_nombre[id_bomba_hidraulica] = "Bomba Hidráulica"
				edificio_nombre[id_cable] = "Cable"
				edificio_nombre[id_cinta_grande] = "Cinta Grande"
				edificio_nombre[id_cinta_rapida] = "Cinta Rápida"
				edificio_nombre[id_cinta_transportadora] = "Cinta Transportadora"
				edificio_nombre[id_cinta_reforzada] = "Cinta Transportadora Reforzada"
				edificio_nombre[id_cinta_rapida_reforzada] = "Cinta Rápida Reforzada"
				edificio_nombre[id_cruce] = "Cruce"
				edificio_nombre[id_deposito] = "Depósito"
				edificio_nombre[id_energia_infinita] = "Energía Infinita"
				edificio_nombre[id_enrutador] = "Enrutador"
				edificio_nombre[id_ensambladora] = "Ensambladora"
				edificio_nombre[id_extractor_atmosferico] = "Extractor Atmosférico"
				edificio_nombre[id_fabrica_de_concreto] = "Fábrica de Concreto"
				edificio_nombre[id_fabrica_de_drones] = "Fábrica de Drones"
				edificio_nombre[id_fabrica_de_drones_grande] = "Fábrica de Drones Grande"
				edificio_nombre[id_fabrica_de_lubricante] = "Fábrica de Lubricante"
				edificio_nombre[id_generador] = "Generador"
				edificio_nombre[id_generador_geotermico] = "Generador Geotérmico"
				edificio_nombre[id_horno] = "Horno"
				edificio_nombre[id_horno_de_lava] = "Horno de Lava"
				edificio_nombre[id_lanzallamas] = "Lanzallamas"
				edificio_nombre[id_laser] = "Láser"
				edificio_nombre[id_liquido_infinito] = "Líquido Infinito"
				edificio_nombre[id_memoria] = "Memoria"
				edificio_nombre[id_mensaje] = "Mensaje"
				edificio_nombre[id_mina] = "Mina"
				edificio_nombre[id_modulo] = "Módulo"
				edificio_nombre[id_mortero] = "Mortero"
				edificio_nombre[id_muro] = "Muro"
				edificio_nombre[id_muro_reforzado] = "Muro Reforzado"
				edificio_nombre[id_nucleo] = "Núcleo"
				edificio_nombre[id_onda_de_choque] = "Onda de Choque"
				edificio_nombre[id_overflow] = "Overflow"
				edificio_nombre[id_panel_solar] = "Panel Solar"
				edificio_nombre[id_pantalla] = "Pantalla"
				edificio_nombre[id_perforadora_de_petroleo] = "Perforadora de Petróleo"
				edificio_nombre[id_planta_de_enriquecimiento] = "Planta de Enriquecimiento"
				edificio_nombre[id_planta_de_reciclaje] = "Planta de Reciclaje"
				edificio_nombre[id_planta_desalinizadora] = "Planta Desalinizadora"
				edificio_nombre[id_planta_nuclear] = "Planta Nuclear"
				edificio_nombre[id_planta_quimica] = "Planta Química"
				edificio_nombre[id_procesador] = "Procesador"
				edificio_nombre[id_puerto_de_carga] = "Puerto de Carga"
				edificio_nombre[id_recurso_infinito] = "Recurso Infinito"
				edificio_nombre[id_refineria_de_metales] = "Refinería de Metales"
				edificio_nombre[id_refineria_de_petroleo] = "Refinería de Petróleo"
				edificio_nombre[id_rifle] = "Rifle"
				edificio_nombre[id_selector] = "Selector"
				edificio_nombre[id_silo_de_misiles] = "Silo de Misiles"
				edificio_nombre[id_taladro] = "Taladro"
				edificio_nombre[id_taladro_de_explosion] = "Taladro de Explosión"
				edificio_nombre[id_taladro_electrico] = "Taladro Eléctrico"
				edificio_nombre[id_torre_basica] = "Torre básica"
				edificio_nombre[id_torre_de_alta_tension] = "Torre de Alta Tensión"
				edificio_nombre[id_torre_reparadora] = "Torre Reparadora"
				edificio_nombre[id_triturador] = "Triturador"
				edificio_nombre[id_tuberia] = "Tubería"
				edificio_nombre[id_tuberia_subterranea] = "Tubería Subterránea"
				edificio_nombre[id_tunel] = "Túnel"
				edificio_nombre[id_tunel_salida] = "Túnel salida"
				edificio_nombre[id_turbina] = "Turbina"
				edificio_nombre[id_horno_electrico] = "Horno Eléctrico"
			#endregion
			#region Liquidos
				liquido_nombre[idl_acido] = "Ácido"
				liquido_nombre[idl_agua] = "Agua"
				liquido_nombre[idl_agua_salada] = "Agua Salada"
				liquido_nombre[idl_lava] = "Lava"
				liquido_nombre[idl_lubricante] = "Lubricante"
				liquido_nombre[idl_petroleo] = "Petróleo"
			#endregion
			misiles_descripcion[0] = "Un simple misil teledirigido"
			misiles_descripcion[1] = "Destruye un área con múltiples explosiones"
			misiles_descripcion[2] = "Destruye la base enemiga y gana la partida instantánemanetes"
			misiles_nombre[0] = "Misil de Crucero"
			misiles_nombre[1] = "Misil de Racimo"
			misiles_nombre[2] = "Misil Nuclear"
			objetivos_nombre[idm_conseguir] = "conseguir"
			objetivos_nombre[idm_tener_acumulado] = "tener almacenado"
			objetivos_nombre[idm_construir] = "construir"
			objetivos_nombre[idm_tener_construido] = "tener construido"
			objetivos_nombre[idm_sobrevivir_oleadas] = "sobrevivir a"
			objetivos_nombre[idm_sin_objetivo] = "sin objetivo"
			objetivos_nombre[idm_apretar_ADWS] = "apretar ADWS"
			objetivos_nombre[idm_cargar_edificio] = "cargar edificio"
			objetivos_nombre[idm_destruir_edificio] = "destruir edificio"
			planta_quimica_descripcion[0] = "Consume Azufre y energía para producir Ácido"
			planta_quimica_descripcion[1] = "Utiliza Compuesto Incendiario y Ácido para producir Explosivos"
			planta_quimica_descripcion[2] = "Utiliza Ácido, Cobre y energía para producir Baterías"
			planta_quimica_receta[0] = "Ácido"
			planta_quimica_receta[1] = "Explosivos"
			planta_quimica_receta[2] = "Baterías"
			#region Procesador
				procesador_instrucciones_nombre[0] = "Continuar"
				procesador_instrucciones_nombre[1] = "Asignar variable"
				procesador_instrucciones_nombre[2] = "Operaciones de una variable"
				procesador_instrucciones_nombre[3] = "Operaciones de dos variables"
				procesador_instrucciones_nombre[4] = "Saltar a línea"
				procesador_instrucciones_nombre[5] = "Leer información de edificio"
				procesador_instrucciones_nombre[6] = "Controlar edificio"
				procesador_instrucciones_nombre[7] = "Leer datos de Memoria"
				procesador_instrucciones_nombre[8] = "Escribir datos a Memoria"
				procesador_instrucciones_nombre[9] = "Dibujar a Pantalla"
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
				procesador_nombres_1var = ["seno", "coseno", "tangente", "aleatorio", "piso", "redondeo", "cielo", "cuadrado", "raíz", "pi"]
				procesador_nombres_2var = [" + ", " - ", " * ", " / ", " división entera ", " módulo ", " o ", " y ", " o exclusivo ", " << ", " >> ", " elevado "]
				procesador_nombres_draw = ["Limpiar", "Imprimir", "Color grb", "Color hsv", "Rectángulo", "Línea", "Triángulo", "Círculo", "Texto", "Punto"]
				procesador_nombres_read_data = ["activado", "carga", "líquido tipo", "líquido almacen", "líquido capacidad", "líquido produccion", "líquido consumo", "energía almacenada", "energía capacidad", "energía producida", "energía consumida", "mode", "select"]
			#endregion
			#region Recursos
				recurso_descripcion[idr_acero] = "Recurso útil para la construcción de infrastructura intermedia"
				recurso_descripcion[idr_arena] = "Recurso necesario para la producción de bienes refinados como Vidrio o Concreto"
				recurso_descripcion[idr_arena_cuprica] = "Puede ser utilizada como Arena para producir Concreto, o refinada con Ácido en una Refinería de Metales para obtener Cobre"
				recurso_descripcion[idr_arena_ferrica] = "Puede ser utilizada como Arena para producir Concreto, o refinada con Ácido en una Refinería de Metales para obtener Hierro"
				recurso_descripcion[idr_azufre] = "Recurso esencial para producir Ácido en una Planta Química"
				recurso_descripcion[idr_bateria] = "Recurso necesario para la producción de todo tipo de Drones"
				recurso_descripcion[idr_bronce] = "Recurso útil para la construcción de infrastructura intermedia"
				recurso_descripcion[idr_carbon] = "Combustible básico, útil para el funcionamiento de Hornos y Generadores"
				recurso_descripcion[idr_cobre] = "Recurso básico, escencial para los primeros edificios. Puede ser refinado para obtener Bronce"
				recurso_descripcion[idr_compuesto_incendiario] = "Combustible avanzado, más eficiente y duradero que el Carbón"
				recurso_descripcion[idr_concreto] = "Recurso útil para la construcción de infrastructura intermedia"
				recurso_descripcion[idr_electronicos] = "Recurso utilizado para la fabricación de drones y edificios avanzados y de procesamiento"
				recurso_descripcion[idr_explosivo] = "Recurso explosivo, utilizado como munición o para minería pesada"
				recurso_descripcion[idr_hierro] = "Recurso básico, escencial para los primeros edificios"
				recurso_descripcion[idr_modulos] = "Investiga los Módulos y construye dos Ensambladores juntos para empezar a producirlos"
				recurso_descripcion[idr_piedra] = "Recurso necesario para la producción de Concreto. Puede ser transformado en Arena en un Triturador"
				recurso_descripcion[idr_piedra_cuprica] = "Puede ser utilizada como Piedra normal o triturada en Arena Cúprica para obtener Cobre"
				recurso_descripcion[idr_piedra_ferrica] = "Puede ser utilizada como Piedra normal o triturada en Arena Férrica para obtener Hierro"
				recurso_descripcion[idr_piedra_sulfatada] = "Puede ser utilizada como Piedra normal o triturada para obtener Azufre"
				recurso_descripcion[idr_plastico] = "Material ligero, útil en la producción de Drones"
				recurso_descripcion[idr_sal] = "Recurso útil para mejorar otros procesos industriales como la planta química, refinería de petróleo y producción de Vidrio"
				recurso_descripcion[idr_vidrio] = "Recurso útil en infraestructura pesada, óptica y procesos químicos"
				recurso_descripcion[idr_uranio_bruto] = "Uranio sin refinar, útil como munición. Puede ser refinado para dividir el Uranio Empobrecido del Enriquecido"
				recurso_descripcion[idr_uranio_empobrecido] = "Uranio 238, necesario para acompañar la producción de energía en Plantas Nucleares. Y útil como munición"
				recurso_descripcion[idr_uranio_enriquecido] = "Uranio 235, útil para la generación de energía en Plantas Nucleares"
				recurso_descripcion[idr_bauxita] = "Piedra útil para triturar y producir Alumina"
				recurso_descripcion[idr_alumina] = "Arena abrasiva que se funde en un Horno para producir Aluminio. También mejora la producción de Taladros y sirve como Arena para producir Concreto"
				recurso_descripcion[idr_aluminio] = "Material ligero útil para estructuras tecnológicas y para la construcción de drones aéreos y marítimos"
				recurso_nombre[idr_acero] = "Acero"
				recurso_nombre[idr_arena] = "Arena"
				recurso_nombre[idr_arena_cuprica] = "Arena Cúprica"
				recurso_nombre[idr_arena_ferrica] = "Arena Férrica"
				recurso_nombre[idr_azufre] = "Azufre"
				recurso_nombre[idr_bateria] = "Batería"
				recurso_nombre[idr_bronce] = "Bronce"
				recurso_nombre[idr_carbon] = "Carbón"
				recurso_nombre[idr_cobre] = "Cobre"
				recurso_nombre[idr_compuesto_incendiario] = "Compuesto Incendiario"
				recurso_nombre[idr_concreto] = "Concreto"
				recurso_nombre[idr_electronicos] = "Electrónicos"
				recurso_nombre[idr_explosivo] = "Explosivo"
				recurso_nombre[idr_hierro] = "Hierro"
				recurso_nombre[idr_modulos] = "Módulos"
				recurso_nombre[idr_piedra] = "Piedra"
				recurso_nombre[idr_piedra_cuprica] = "Piedra Cúprica"
				recurso_nombre[idr_piedra_ferrica] = "Piedra Férrica"
				recurso_nombre[idr_piedra_sulfatada] = "Piedra Sulfatada"
				recurso_nombre[idr_plastico] = "Plástico"
				recurso_nombre[idr_sal] = "Sal"
				recurso_nombre[idr_vidrio] = "Vidrio"
				recurso_nombre[idr_uranio_bruto] = "Uranio Bruto"
				recurso_nombre[idr_uranio_empobrecido] = "Uranio Empobrecido"
				recurso_nombre[idr_uranio_enriquecido] = "Uranio Enriquecido"
				recurso_nombre[idr_bauxita] = "Bauxita"
				recurso_nombre[idr_alumina] = "Alumina"
				recurso_nombre[idr_aluminio] = "Aluminio"
			#endregion
			#region Terrenos
				terreno_nombre[idt_agua] = "Agua"
				terreno_nombre[idt_agua_profunda] = "Agua Profunda"
				terreno_nombre[idt_agua_salada] = "Agua Salada"
				terreno_nombre[idt_agua_salada_profunda] = "Agua Salada Profunda"
				terreno_nombre[idt_arena] = "Arena"
				terreno_nombre[idt_basalto] = "Basalto"
				terreno_nombre[idt_basalto_sulfatado] = "Basalto Sulfatado"
				terreno_nombre[idt_bauxita] = "Bauxita"
				terreno_nombre[idt_ceniza] = "Ceniza"
				terreno_nombre[idt_hielo] = "Hielo"
				terreno_nombre[idt_lava] = "Lava"
				terreno_nombre[idt_nieve] = "Nieve"
				terreno_nombre[idt_pared_de_arena] = "Pared de Arena"
				terreno_nombre[idt_pared_de_nieve] = "Pared de Nieve"
				terreno_nombre[idt_pared_de_pasto] = "Pared de Pasto"
				terreno_nombre[idt_pared_de_piedra] = "Pared de Piedra"
				terreno_nombre[idt_pasto] = "Pasto"
				terreno_nombre[idt_petroleo] = "Petróleo"
				terreno_nombre[idt_piedra] = "Piedra"
				terreno_nombre[idt_piedra_cuprica] = "Piedra Cúprica"
				terreno_nombre[idt_piedra_ferrica] = "Piedra Férrica"
				terreno_nombre[idt_salar] = "Salar"
			#endregion
			variable_struct_set(L, "abrir_en_LAN", "Abrir en LAN")
			variable_struct_set(L, "activado", "Activado")
			variable_struct_set(L, "ajustes", "Ajustes")
			variable_struct_set(L, "aliado", "ALIADO")
			variable_struct_set(L, "almacen", "Almacén")
			variable_struct_set(L, "almacen_acepta", "Acepta")
			variable_struct_set(L, "almacen_acepta_todo", "Acepta todo")
			variable_struct_set(L, "almacen_almacen", "Almacen")
			variable_struct_set(L, "almacen_combustion", "Combustión")
			variable_struct_set(L, "almacen_consumiendo", "Consumiendo")
			variable_struct_set(L, "almacen_de_su_capacidad", "de su capacidad")
			variable_struct_set(L, "almacen_entrega", "Entrega")
			variable_struct_set(L, "almacen_entrega_todo", "Entrega todo")
			variable_struct_set(L, "almacen_funcionando_al", "Funcionando al")
			variable_struct_set(L, "almacen_proceso", "Proceso")
			variable_struct_set(L, "almacen_produciendo", "Produciendo")
			variable_struct_set(L, "almacen_recursos_disponibles", "Recursos disponibles")
			variable_struct_set(L, "almacen_sin_receta", "Sin Receta")
			variable_struct_set(L, "almacen_sin_recursos", "Sin recursos")
			variable_struct_set(L, "almacen_total", "Total")
			variable_struct_set(L, "archivo_obsoleto", "Error\n\narchivo obsoleto")
			variable_struct_set(L, "autoguardado", "Guardado Automático")
			variable_struct_set(L, "buscar_servidores_en_LAN", "Buscar servidores en LAN")
			variable_struct_set(L, "campanna_abandonar", "Abandonar ataque")
			variable_struct_set(L, "campanna_bajo_ataque", "¡Territorio bajo ataque!")
			variable_struct_set(L, "campanna_botin", "Botín")
			variable_struct_set(L, "campanna_capital_enemiga", "Capital enemiga")
			variable_struct_set(L, "campanna_ceder", "Ceder territorio")
			variable_struct_set(L, "campanna_costo", "Costo de ataque")
			variable_struct_set(L, "campanna_defender", "Defender")
			variable_struct_set(L, "campanna_derrota", "¡Nuestro núcleo central ha sido capturado!\nHas Perdido")
			variable_struct_set(L, "campanna_en_curso", "Ataque en curso")
			variable_struct_set(L, "campanna_entrar", "Entrar")
			variable_struct_set(L, "campanna_mejora", "Mejora")
			variable_struct_set(L, "campanna_mejorar", "Mejorar")
			variable_struct_set(L, "campanna_mision", "Requiere territorio")
			variable_struct_set(L, "campanna_pasar_turno", "Pasar turno")
			variable_struct_set(L, "campanna_produccion", "Producción")
			variable_struct_set(L, "campanna_reiniciar", "Reiniciar campaña")
			variable_struct_set(L, "campanna_requisitos", "Tecnologías requeridas")
			variable_struct_set(L, "campanna_territorio_enemigo", "Territorio enemigo")
			variable_struct_set(L, "campanna_turno", "Turno")
			variable_struct_set(L, "campanna_tutorial_abrir", "¡Misión 1 cumplida! Cada territorio conquistado generará recursos, úsalos para investigar tecnologías y conquistar más. Cuidado, hay enemigos expandiéndose.")
			variable_struct_set(L, "campanna_tutorial_atacar", "Ahora ataquemos la misión 2.")
			variable_struct_set(L, "campanna_tutorial_cerrar", "Ya tienes lo necesario para la misión 2. Vuelve al planeta.")
			variable_struct_set(L, "campanna_tutorial_horno", "Investiga el Horno: permite fundir bronce, acero y vidrio.")
			variable_struct_set(L, "campanna_tutorial_rifle", "Investiga el Rifle: una torre de defensa más potente.")
			variable_struct_set(L, "campanna_tutorial_turno", "Recursos insuficientes, pasa de turno para producir más.")
			variable_struct_set(L, "campanna_victoria", "¡Núcleo central enemigo capturado! Ya no molestarán más.")
			variable_struct_set(L, "cancelar", "Cancelar")
			variable_struct_set(L, "carga", "Carga")
			variable_struct_set(L, "cargar_partida", "Cargar Partida")
			variable_struct_set(L, "cargar_plano", "Cargar Plano")
			variable_struct_set(L, "conectando", "Conectando")
			variable_struct_set(L, "conectarse_a", "Conectarse a")
			variable_struct_set(L, "construir_combinar_liquidos", "No se puede combinar líquidos")
			variable_struct_set(L, "construir_enemigos_cerca", "¡Hay enemigos demasiado cerca!")
			variable_struct_set(L, "construir_hielo_combustible", "Sobre Hielo necesita quemar Carbón o Compuesto Incendiario")
			variable_struct_set(L, "construir_ocupado", "Terreno ocupado")
			variable_struct_set(L, "construir_recursos_insuficientes", "Recursos insuficientes")
			variable_struct_set(L, "construir_sobre_agua", "Necesita ser construido sobre agua")
			variable_struct_set(L, "construir_sobre_agua_lava", "Necesita ser construido sobre agua, petróleo, lava o hielo")
			variable_struct_set(L, "construir_sobre_lava", "Necesita ser construido sobre lava")
			variable_struct_set(L, "construir_sobre_minerales", "Necesita ser construido sobre minerales")
			variable_struct_set(L, "construir_sobre_minerales_piedra", "Necesita ser construido sobre minerales, piedra o arena")
			variable_struct_set(L, "construir_sobre_salar", "No puede ser construido sobre un salar")
			variable_struct_set(L, "construir_terreno_hielo", "Terreno demasiado inestable")
			variable_struct_set(L, "construir_terreno_invalido", "Terreno inválido")
			variable_struct_set(L, "construir_zona_enemigos", "Zona de generación de enemigos")
			variable_struct_set(L, "continuar", "Continuar")
			variable_struct_set(L, "controles", "Controles")
			variable_struct_set(L, "cuevas", "Cuevas")
			variable_struct_set(L, "desactivado", "Desactivado")
			variable_struct_set(L, "descargar_para_jugar_en_LAN", "Descargar para jugar en LAN")
			variable_struct_set(L, "desierto", "Desierto")
			variable_struct_set(L, "dificil", "Difícil")
			variable_struct_set(L, "dificultad", "Dificultad")
			variable_struct_set(L, "editar_desde_adentro", "Editar desde adentro")
			variable_struct_set(L, "editor_Reemplazar", "Reemplazar")
			variable_struct_set(L, "editor_activar_oleadas", "Activar oleadas")
			variable_struct_set(L, "editor_add", "Añadir")
			variable_struct_set(L, "editor_add_contorno", "Añadir contorno de")
			variable_struct_set(L, "editor_add_manchas", "Añadir manchas de")
			variable_struct_set(L, "editor_add_text", "Añadir texto")
			variable_struct_set(L, "editor_al_rededor", "Al rededor de")
			variable_struct_set(L, "editor_amplitud", "amplitud")
			variable_struct_set(L, "editor_apertura", "Apertura")
			variable_struct_set(L, "editor_aplanar", "Aplanar")
			variable_struct_set(L, "editor_aplanar_con", "Aplanar con")
			variable_struct_set(L, "editor_automata", "Autómata")
			variable_struct_set(L, "editor_bioma", "Bioma")
			variable_struct_set(L, "editor_borde", "Bordes")
			variable_struct_set(L, "editor_borrar_menas", "Borrar menas")
			variable_struct_set(L, "editor_cambiar_base", "Cambiar posición de la base")
			variable_struct_set(L, "editor_cambiar_oleadas", "Activar / Desactivar oleadas")
			variable_struct_set(L, "editor_cambiar_zona", "Cambia zona de aparición de enemigos")
			variable_struct_set(L, "editor_carga_inicial", "Carga inicial")
			variable_struct_set(L, "editor_cargar", "Cargar escenario")
			variable_struct_set(L, "editor_cierre", "Cierre")
			variable_struct_set(L, "editor_clic", "Clic izquierdo para")
			variable_struct_set(L, "editor_clic_aplicar", "Clic para aplicar")
			variable_struct_set(L, "editor_con", "con")
			variable_struct_set(L, "editor_configuracion", "Configuración")
			variable_struct_set(L, "editor_contorno", "Contorno")
			variable_struct_set(L, "editor_cualquiera", "cualquiera")
			variable_struct_set(L, "editor_de", "de")
			variable_struct_set(L, "editor_del_islas", "Eliminar islas")
			variable_struct_set(L, "editor_del_manchas", "Eliminar manchas de")
			variable_struct_set(L, "editor_del_tiempo", "del tiempo")
			variable_struct_set(L, "editor_desactivar_oleadas", "Desactivar oleadas")
			variable_struct_set(L, "editor_cronometro", "Cronómetro")
			variable_struct_set(L, "editor_edificios_disponibles", "Edificios disponibles")
			variable_struct_set(L, "editor_editar_mapa", "Editar mapa")
			variable_struct_set(L, "editor_el", "el")
			variable_struct_set(L, "editor_eliminar_objetivo", "Eliminar objetivo")
			variable_struct_set(L, "editor_generar_terreno", "Generar terreno")
			variable_struct_set(L, "editor_guardar", "Guardar escenario")
			variable_struct_set(L, "editor_ignorar", "Ignorar")
			variable_struct_set(L, "editor_intentos", "intentos")
			variable_struct_set(L, "editor_iteraciones", "iteraciones")
			variable_struct_set(L, "editor_luego_de", "luego de")
			variable_struct_set(L, "editor_manchas", "Manchas de Terreno")
			variable_struct_set(L, "editor_marcar_tiles", "Marcar Tiles")
			variable_struct_set(L, "editor_mas_pequenas", "más pequeñas que")
			variable_struct_set(L, "editor_menas", "Menas de recursos")
			variable_struct_set(L, "editor_mostrar", "Mostrar")
			variable_struct_set(L, "editor_mover_a", "Mover a")
			variable_struct_set(L, "editor_mover_camara", "Mover cámara")
			variable_struct_set(L, "editor_multiplicador_vida", "Multiplicador de vida de los enemigos")
			variable_struct_set(L, "editor_next", "sig")
			variable_struct_set(L, "editor_nucleo", "Preparar núcleo")
			variable_struct_set(L, "editor_nucleo_borde", "% del borde, enemigos a")
			variable_struct_set(L, "editor_nucleo_recursos", "casillas alcanzables de cobre, hierro y carbón (0: ruta terrestre a los enemigos)")
			variable_struct_set(L, "editor_nuevo_objetivo", "Nombre objetivo")
			variable_struct_set(L, "editor_objetivo", "Objetivo")
			variable_struct_set(L, "editor_objetivos", "Objetivos")
			variable_struct_set(L, "editor_piedra_fondo", "cambiar la piedra de fondo")
			variable_struct_set(L, "editor_prev", "ant")
			variable_struct_set(L, "editor_primera_ronda", "Tiempo primera ronda")
			variable_struct_set(L, "editor_reemplazar", "reemplazar")
			variable_struct_set(L, "editor_rellenar", "Rellenar")
			variable_struct_set(L, "editor_repetir", "repetir")
			variable_struct_set(L, "editor_ruido", "Ruido")
			variable_struct_set(L, "editor_seed", "Semilla")
			variable_struct_set(L, "editor_segundos", "s")
			variable_struct_set(L, "editor_siguiente_ronda", "Tiempo entre rondas")
			variable_struct_set(L, "editor_size", "de tamaño")
			variable_struct_set(L, "editor_size_map", "Tamaño del mapa")
			variable_struct_set(L, "editor_sobre", "sobre")
			variable_struct_set(L, "editor_spawn_borde", "% del borde contrario,")
			variable_struct_set(L, "editor_texto_victoria", "Text de victoria")
			variable_struct_set(L, "editor_veces", "veces cada 10 000 casillas")
			variable_struct_set(L, "enciclopedia_aerea", "Unidad aérea")
			variable_struct_set(L, "enciclopedia_combustible", "Combustible por")
			variable_struct_set(L, "enciclopedia_consejos", "Consejos")
			variable_struct_set(L, "enciclopedia_construir", "Construir")
			variable_struct_set(L, "enciclopedia_consume", "Consume")
			variable_struct_set(L, "enciclopedia_coste_construccion", "Coste de construcción")
			variable_struct_set(L, "enciclopedia_edificios", "Edificios")
			variable_struct_set(L, "enciclopedia_inutil", "No es útil en el núcleo")
			variable_struct_set(L, "enciclopedia_investigar", "Investigar")
			variable_struct_set(L, "enciclopedia_necesario_para_construir", "Necesario para construir")
			variable_struct_set(L, "enciclopedia_necesario_para_producir", "Necesario para producir")
			variable_struct_set(L, "enciclopedia_produce", "Produce")
			variable_struct_set(L, "enciclopedia_producido_en", "Producido en")
			variable_struct_set(L, "enciclopedia_recursos", "Recursos")
			variable_struct_set(L, "enciclopedia_size", "Tamaño")
			variable_struct_set(L, "enciclopedia_tecnologia", "Tecnología")
			variable_struct_set(L, "enciclopedia_unidades", "Unidades")
			variable_struct_set(L, "enciclopedia_usado_en", "Usado en")
			variable_struct_set(L, "enciclopedia_vida", "Vida máxima")
			variable_struct_set(L, "enemigo", "Enemigo")
			variable_struct_set(L, "energia_consumida", "Energía consumida")
			variable_struct_set(L, "energia_perdida", "Energía perdida")
			variable_struct_set(L, "energia_producida", "Energía producida")
			variable_struct_set(L, "fabricando", "Fabricando")
			variable_struct_set(L, "facil", "Fácil")
			variable_struct_set(L, "falta_tecnologia", "Falta Tecnología")
			variable_struct_set(L, "flujo_almacenado", "Almacenado")
			variable_struct_set(L, "flujo_consumo", "Consumo")
			variable_struct_set(L, "flujo_flujo", "Tubería")
			variable_struct_set(L, "flujo_generacion", "Generación")
			variable_struct_set(L, "flujo_liquido", "líquido")
			variable_struct_set(L, "flujo_sin_liquido", "Sin líquidos")
			variable_struct_set(L, "game_activar", "Activar")
			variable_struct_set(L, "game_creando_dron", "Creando")
			variable_struct_set(L, "game_enciclopedia", "Enciclopedia")
			variable_struct_set(L, "game_first_wave", "para la primera oleada")
			variable_struct_set(L, "game_limite_dron", "Límite de Drones alcanzado")
			variable_struct_set(L, "game_next_wave", "para la siguiente oleada")
			variable_struct_set(L, "game_producira", "Producirá")
			variable_struct_set(L, "game_puerto_carga", "Conecta con otro Puerto de Carga")
			variable_struct_set(L, "game_vincular_procesador", "Vincula con cualquier edificio")
			variable_struct_set(L, "guardado", "Guardado")
			variable_struct_set(L, "guardar", "Guardar")
			variable_struct_set(L, "guardar_plano", "Guardar Plano")
			variable_struct_set(L, "hotkey", "atajo")
			variable_struct_set(L, "islas", "Islas")
			variable_struct_set(L, "jugador_ia", "IA")
			variable_struct_set(L, "jugadores", "Jugadores")
			variable_struct_set(L, "marcar_objetivo", "Marcar Objetivo")
			variable_struct_set(L, "medio", "Medio")
			variable_struct_set(L, "menu_cargar_escenario", "Cargar Escenario")
			variable_struct_set(L, "menu_claves", "Sandbox")
			variable_struct_set(L, "menu_editor", "Editor")
			variable_struct_set(L, "menu_grabaciones", "Grabaciones")
			variable_struct_set(L, "menu_grabar", "Grabar")
			variable_struct_set(L, "menu_hexdustry", "HEXDUSTRY")
			variable_struct_set(L, "menu_html", "Rendimiento reducido por HTML5")
			variable_struct_set(L, "menu_juego_rapido", "Juego Rápido")
			variable_struct_set(L, "menu_mapa", "MAPA")
			variable_struct_set(L, "menu_mision", "Misión")
			variable_struct_set(L, "menu_modo_infinito", "Modo infinito")
			variable_struct_set(L, "menu_modo_misiones", "Modo misiones")
			variable_struct_set(L, "menu_modo_oleadas", "Modo oleadas")
			variable_struct_set(L, "menu_nivel_ia", "Nivel de la IA")
			variable_struct_set(L, "menu_numero_oleadas", "Número de oleadas")
			variable_struct_set(L, "menu_precio_tecnologia", "Precio Tecnología")
			variable_struct_set(L, "menu_sin_archivos", "Sin escenarios aún")
			variable_struct_set(L, "menu_sin_blueprints", "Sin planos aún")
			variable_struct_set(L, "menu_sin_grabaciones", "Sin Grabaciones")
			variable_struct_set(L, "menu_sin_limite", "Sin límite")
			variable_struct_set(L, "menu_size_little", "Pequeño")
			variable_struct_set(L, "menu_size_medium", "Mediano")
			variable_struct_set(L, "menu_size_large", "Grande")
			variable_struct_set(L, "menu_size_huge", "Enorme")
			variable_struct_set(L, "menu_tiempo_limite", "Tiempo límite")
			variable_struct_set(L, "menu_tutorial", "Campaña")
			variable_struct_set(L, "misil_listo", "listo")
			variable_struct_set(L, "mision_enemigos", "oleadas de enemigos")
			variable_struct_set(L, "mision_tiempo", "Tiempo restante")
			variable_struct_set(L, "mision_tiempo_agotado", "Se acabó el tiempo")
			variable_struct_set(L, "modo_ia", "MODO IA")
			variable_struct_set(L, "modulo_aturdir", "33% más duración de aturdimiento")
			variable_struct_set(L, "modulo_cadencia", "30% más cadencia de fuego")
			variable_struct_set(L, "modulo_canalizar", "Canaliza 50% más rápido")
			variable_struct_set(L, "modulo_dmg", "30% más daño")
			variable_struct_set(L, "modulo_edificio_con_modulo", "Este edificio ya tiene un módulo")
			variable_struct_set(L, "modulo_edificio_sin_modulo", "Este edificio no acepta módulos")
			variable_struct_set(L, "modulo_extraccion", "40% más velocidad de extracción")
			variable_struct_set(L, "modulo_mas_liquido", "Produce 20% más")
			variable_struct_set(L, "modulo_menos_electricidad", "25% menos consumo eléctrico")
			variable_struct_set(L, "modulo_menos_liquido", "25% menos consumo de")
			variable_struct_set(L, "modulo_nuclear", "Corta automáticamente la planta si se queda sin agua")
			variable_struct_set(L, "modulo_nucleo", "Aumenta en 2 el máximo de drones aliados de cada tipo")
			variable_struct_set(L, "modulo_produccion", "Produce 30% más rápido")
			variable_struct_set(L, "modulo_reparadora", "Repara 20% más rápido")
			variable_struct_set(L, "modulo_sal", "Extrae 50% más")
			variable_struct_set(L, "modulo_sin_edificio", "Necesita un edificio")
			variable_struct_set(L, "multijugador", "Multijugador")
			variable_struct_set(L, "nieve", "Nieve")
			variable_struct_set(L, "no_se_puede_vaciar", "No se puede vaciar\nHay edificios que aún fuerzan")
			variable_struct_set(L, "nuevo_archivo", "Nuevo archivo")
			variable_struct_set(L, "pausa", "P A U S A")
			variable_struct_set(L, "pausa_UI", "Ocultar interfaz")
			variable_struct_set(L, "pausa_animacion", "Animaciones del terreno")
			variable_struct_set(L, "pausa_audio", "SONIDO")
			variable_struct_set(L, "pausa_continuar", "Continuar")
			variable_struct_set(L, "pausa_graficos", "GRÁFICOS")
			variable_struct_set(L, "pausa_humo", "Humo")
			variable_struct_set(L, "pausa_iluminacion", "Iluminación")
			variable_struct_set(L, "pausa_info", "Información adicional")
			variable_struct_set(L, "pausa_interfaz", "INTERFAZ")
			variable_struct_set(L, "pausa_musica", "Música")
			variable_struct_set(L, "pausa_partida", "PARTIDA")
			variable_struct_set(L, "pausa_red_electrica", "Red eléctrica")
			variable_struct_set(L, "pausa_sonido", "Efectos")
			variable_struct_set(L, "personalizado", "Personalizado")
			variable_struct_set(L, "praderas", "Praderas")
			variable_struct_set(L, "presiona_tecla", "PRESIONA CUALQUIER TECLA")
			variable_struct_set(L, "procesador_add", "Añadir")
			variable_struct_set(L, "procesador_borrar", "Borrar")
			variable_struct_set(L, "procesador_cargar", "Cargar código")
			variable_struct_set(L, "procesador_clonar", "Clonar")
			variable_struct_set(L, "procesador_continue", "Continuar")
			variable_struct_set(L, "procesador_control", "Controlar")
			variable_struct_set(L, "procesador_draw", "Dibujar")
			variable_struct_set(L, "procesador_from", "desde")
			variable_struct_set(L, "procesador_guardar", "Guardar código")
			variable_struct_set(L, "procesador_if", "si")
			variable_struct_set(L, "procesador_into_value_of_cell", "al valor en la celda")
			variable_struct_set(L, "procesador_jump", "salta a la línea")
			variable_struct_set(L, "procesador_next_step", "Siguiente instrucción")
			variable_struct_set(L, "procesador_of", "de")
			variable_struct_set(L, "procesador_set", "Asignar")
			variable_struct_set(L, "procesador_subir", "Subir")
			variable_struct_set(L, "procesador_to", "a")
			variable_struct_set(L, "procesador_to_set", "para asignar")
			variable_struct_set(L, "procesador_to_value_of_cell", "al valor en la celda")
			variable_struct_set(L, "procesador_vincular", "Vincular edificios")
			variable_struct_set(L, "procesador_write", "Escribir")
			variable_struct_set(L, "puerto_carga_a", "a")
			variable_struct_set(L, "puerto_carga_de", "de")
			variable_struct_set(L, "puerto_carga_llevar", "Llevar")
			variable_struct_set(L, "puntaje", "Puntaje")
			variable_struct_set(L, "puntaje_economia", "Economía")
			variable_struct_set(L, "puntaje_territorio", "Territorio")
			variable_struct_set(L, "puntaje_total", "Total")
			variable_struct_set(L, "puntaje_tu", "Tú")
			variable_struct_set(L, "recursos_obtenidos", "Recursos obtenidos")
			variable_struct_set(L, "red_bateria", "Batería")
			variable_struct_set(L, "red_consumo", "Consumo")
			variable_struct_set(L, "red_energia", "energía")
			variable_struct_set(L, "red_generacion", "Generación")
			variable_struct_set(L, "red_perdida", "Pérdida por cables")
			variable_struct_set(L, "red_red", "Red")
			variable_struct_set(L, "salir", "Salir")
			variable_struct_set(L, "server_desconectado", "Se ha perdido la conexión con el servidor")
			variable_struct_set(L, "server_error_nombre", "Error\n\nTu nombre: \"{0}\" ya está utilizado en ese servidor")
			variable_struct_set(L, "server_error_lleno", "Error\n\nServidor lleno")
			variable_struct_set(L, "server_expulsado", "Te han expulsado del servidor")
			variable_struct_set(L, "server_jugador_desconectado", "{0} se ha desconectado")
			variable_struct_set(L, "server_jugador_expulsado", "{0} ha sido expulsado")
			variable_struct_set(L, "server_jugador_ido", "{0} se ha ido")
			variable_struct_set(L, "server_jugador_unido", "{0} se ha unido")
			variable_struct_set(L, "server_muerto", "Se ha cerrado el servidor")
			variable_struct_set(L, "conexion_inestable", "Conexión inestable")
			variable_struct_set(L, "show_menu_invertir", "Invertir")
			variable_struct_set(L, "show_menu_ningun_liquido", "Ningún líquido")
			variable_struct_set(L, "show_menu_receta", "Receta")
			variable_struct_set(L, "show_menu_unidad", "Unidad")
			variable_struct_set(L, "tiempo", "Tiempo")
			variable_struct_set(L, "vaciar", "Vaciar")
			variable_struct_set(L, "volver", "Volver")
			variable_struct_set(L, "win_defensa_derrota", "Territorio perdido")
			variable_struct_set(L, "win_defensa_victoria", "¡Territorio defendido!")
			variable_struct_set(L, "win_derrota", "Derrota")
			variable_struct_set(L, "win_dmg_causado", "Daño causado")
			variable_struct_set(L, "win_dmg_curado", "Daño curado")
			variable_struct_set(L, "win_dmg_recibido", "Daño recibido")
			variable_struct_set(L, "win_drones", "Drones construidos")
			variable_struct_set(L, "win_drones_perdidos", "Drones perdidos")
			variable_struct_set(L, "win_edificios", "Edificios construidos")
			variable_struct_set(L, "win_edificios_destruidos", "Edificios destruidos")
			variable_struct_set(L, "win_edificios_perdidos", "Edificios perdidos")
			variable_struct_set(L, "win_enemigo_derrota", "El enemigo resistió")
			variable_struct_set(L, "win_enemigo_victoria", "¡Territorio arrebatado al enemigo!")
			variable_struct_set(L, "win_enemigos", "Enemigos eliminados")
			variable_struct_set(L, "win_militar", "Militar")
			variable_struct_set(L, "win_misiones", "Objetivos cumplidos")
			variable_struct_set(L, "win_reintentar", "Intentar de nuevo")
			variable_struct_set(L, "win_salir", "Salir al menú")
			variable_struct_set(L, "win_seguir_jugando", "¿Seguir jugando?")
			variable_struct_set(L, "win_tecnologias", "Tecnologías estudiadas")
			variable_struct_set(L, "win_tiempo", "Tiempo")
			variable_struct_set(L, "win_victoria", "Victoria")
		}
		else if idioma = IDIOMA_RUSO{
			CONTROL_NOMBRE = ["Влево", "Вправо", "Вверх", "Вниз", "Пауза", "Меню", "Вкл/выкл звук", "Вкл/выкл волны", "Скрыть интерфейс", "Показать информацию", "Показать векторы", "Энциклопедия", "Повернуть здание", "Перестроить здания", "Показать сети", "Показать потоки", "Создать проект", "Просмотреть Игроков"]
			categoria_nombre[0] = "Транспорт"
			categoria_nombre[1] = "Добыча"
			categoria_nombre[2] = "Производство"
			categoria_nombre[3] = "Энергия"
			categoria_nombre[4] = "Жидкости"
			categoria_nombre[5] = "Оборона"
			categoria_nombre[6] = "Логика"
			categoria_nombre[7] = "Дронов"
			#region Consejos
				consejos_nombre = ["Управление камерой", "Строительство", "Электросети", "Трубопроводы", "Процессоры", "Уран", "Баланс энергии", "Конвейер по кругу", "Удалённый генератор", "Потери в кабелях", "Печь без топлива", "Застрявший конвейер", "Выбор жидкости", "Станция без охлаждения", "Производство модулей", "Восстановление зданий", "Дрон «Мул»", "Первый процессор", "Бесполезные в Ядре ресурсы", "Морские дроны", "Погода", "Ядерное топливо", "Истощённое месторождение", "Солёная вода", "Переработка нефти", "Враги расширяются", "Вражеская империя", "Вражеская столица"]
				consejos_texto = [[
					"Управление камерой можно изменить в меню управления",
					$"Откройте меню, нажав Escape -> Элементы управления",
					$"{chr(CONTROL_LEFT)}{chr(CONTROL_RIGHT)}{chr(CONTROL_UP)}{chr(CONTROL_DOWN)} для перемещения камеры.",
					$"{chr(CONTROL_LEFT)}{chr(CONTROL_RIGHT)}{chr(CONTROL_UP)}{chr(CONTROL_DOWN)} + Левый Shift для быстрого перемещения.",
					$"Колесо мыши + Левый Control для изменения масштаба.",
					$"{chr(CONTROL_HIDEUI)} чтобы скрыть/показать интерфейс."
				],[
					"Щёлкните правой кнопкой мыши по зданию, чтобы уничтожить его.",
					"Щёлкните правой кнопкой мыши по свободной земле, чтобы открыть меню строительства.",
					$"Колесо мыши или {chr(CONTROL_ROTAR)} для поворота здания.",
					"Левый клик для строительства.",
					"Удерживайте левую кнопку мыши, чтобы протягивать конвейеры, трубопроводы, электросети и стены.",
					"Некоторым зданиям требуется особая поверхность.",
					$"{chr(CONTROL_ROTAR)} чтобы изменить направление "
				],[
					"Электросети позволяют производить, передавать, хранить и потреблять энергию между зданиями.",
					"Здания, производящие энергию:",
					"Здания, передающие энергию:",
					"Здания, хранящие энергию:",
					"Здания, потребляющие энергию:",
					$"Если сеть вырабатывает больше {ENERGIA_LIBRE}, её кабели теряют часть избытка. Чем больше кабелей, тем выше потери; башни не учитываются."
				],[
					"Сети трубопроводов позволяют перемещать жидкости между зданиями.",
					"Жидкости можно производить в некоторых зданиях или добывать с помощью",
					"Затем их можно транспортировать через",
					"Также они могут храниться в",
					"Существует несколько разных жидкостей, и их нельзя смешивать.",
					"Следующие здания используют "
				],[
					"позволяют программировать последовательность инструкций, выполняемых при наличии энергии",
					"Также их можно связывать с другими зданиями для чтения данных или управления ими",
					"Доступные инструкции:",
					"позволяют выводить сообщения из",
					"позволяет хранить до 64 значений",
					"позволяет рисовать на основе инструкций, заданных процессорами",
				],[
					"",
					" добывается напрямую с помощью ",
					"Он полезен для строительства",
					"А также используется в",
					"Затем его можно переработать в ",
					"чтобы отделить ",
					"от",
					"Эти варианты можно использовать вместо",
					"Кроме того,",
					"используется для",
					"Производства энергии в ",
					"Производства ядерного оружия в ",
					"Обогащения урана в "
				],[
					"Если сеть потребляет больше энергии, чем вырабатывает, все её здания работают медленнее. Если вырабатывает больше, излишек теряется, если не хранить его в батареях."
				],[
					"Конвейер, проходящий рядом со зданием, забирает его продукцию. Если эта же линия заканчивается в этом здании, ресурсы возвращаются к нему и могут остановить её. Измените маршрут или используйте укреплённый конвейер, который принимает ресурсы только сзади."
				],[
					"Генератор вдали от ядра труднее защитить. Воздушные враги могут атаковать его и предпочитают генераторы фабрикам. Защитите его башнями или стройте ближе."
				],[
					$"Кабели сети, которая вырабатывает больше {ENERGIA_LIBRE}, теряют часть избытка. Используйте меньше кабелей, соедините её высоковольтными башнями или разделите на несколько сетей."
				],[
					"Печи для работы нужно топливо, помимо материалов. Доставьте ей уголь или зажигательную смесь."
				],[
					"Если здание в конце конвейера не принимает ресурс, вся линия останавливается. Отведите его раньше селектором в здание, которое его использует."
				],[
					"Эта труба касается систем с разными жидкостями, а их нельзя смешивать. " + (DEVISE ? "Перед постройкой покрутите колесо мыши, чтобы выбрать, к какой из них подключиться." : "Перед подтверждением коснитесь в круге жидкости, к которой её подключить.")
				],[
					"Пока Атомная станция сжигает топливо, ей постоянно нужна вода. Если воды не хватает, например насос остался без энергии, станция непрерывно теряет прочность, а при разрушении взрывается и уничтожает всё вокруг. Обеспечьте насосы энергией и храните запас воды."
				],[
					"Два Сборщика, построенные рядом, соединяются и производят Модули из компонентов, пластика и батарей. Если нужны только компоненты, стройте их отдельно."
				],[
					"Разрушенные здания можно вернуть. " + (DEVISE ? $"Удерживайте {chr(CONTROL_REPARAR)}, чтобы увидеть их, и нажмите левой кнопкой, чтобы восстановить, или правой, чтобы отказаться." : "Выберите инструмент восстановления, чтобы увидеть их, и коснитесь каждого, чтобы отстроить заново.")
				],[
					"Мул перевозит ресурсы, но ему нужны указания. Постройте Порт погрузки и укажите, какой ресурс и между какими зданиями возить. Затем выберите Мула и " + (DEVISE ? "нажмите правой кнопкой на Порт, чтобы привязать его." : "коснитесь Порта, чтобы привязать его.")
				],[
					"Нажмите на Процессор, чтобы добавить инструкции и связать его со зданиями, которые нужно считывать или контролировать. Он работает, только если подключён к сети с энергией."
				],[
					"Песок, камень, уголь, зажигательная смесь и сера не нужны ни для строительства, ни для исследований, поэтому везти их в Ядро нет смысла. Отправляйте их в здания, которые их используют."
				],[
					"Фабрика дронов у воды может строить и морских дронов: Катер на Фабрике дронов и Эсминец на Крупном заводе дронов. Они передвигаются только по воде."
				],[
					"Погода меняется каждые несколько минут. В дождь и бурю света меньше, поэтому Солнечные панели и Испаряющие насосы дают меньше. На лугах и в снегах Атмосферный экстрактор даёт больше воды. В пустыне дальность башен и дронов сокращается вдвое."
				],[
					"Необработанный уран нужно очистить, прежде чем использовать как топливо. Отправьте его на Металлургический завод с кислотой: примерно 1 из 100 станет обогащённым ураном, который сжигает Атомная станция, а остальное — обеднённым."
				],[
					"Поверхностные месторождения меди, железа и угля истощаются. Зато Электрический бур на медной или железной породе добывает бесконечно: измельчите породу и отправьте песок на Металлургический завод, чтобы получить медь или железо."
				],[
					"Солёная вода не подходит зданиям, которым нужна вода, например Турбинам или бетонным заводам. Сначала пропустите её через Опреснительную установку, которая заодно даёт соль."
				],[
					"Нажмите на Нефтеперерабатывающий завод и двигайте ползунок температуры: на минимуме он даёт только серу, посередине только пластик, а на максимуме только зажигательную смесь. Между ними получается смесь двух ресурсов."
				],[
					""
				],[
					"Красные территории принадлежат вражеской империи, которая хочет захватить всю планету. Каждый ход она занимает ещё одну территорию, а добравшись до ваших, нападёт на них."
				],[
					"Это столица вражеской империи. Захватите её, и вся империя падёт сразу."
				]]
			#endregion
			#region DRON
				dron_descripcion[idd_arana] = "Стреляет лазером по ближайшим врагам"
				dron_descripcion[idd_barco] = "Ведёт артиллерийский огонь и может передвигаться только по воде"
				dron_descripcion[idd_bombardero] = "Пролетает над врагами, сбрасывая разрушительные взрывчатые вещества по прямой линии"
				dron_descripcion[idd_destructor] = "По сути это тяжёлая артиллерийская батарея, атакующая с моря. Не атакует воздушные единицы"
				dron_descripcion[idd_helicoptero] = "Продвинутая воздушная единица, атакует на расстоянии"
				dron_descripcion[idd_kamikaze] = "Приближается к цели и взрывается, нанося урон"
				dron_descripcion[idd_minero] = "Добывает ресурсы на карте и доставляет их на ближайший склад"
				dron_descripcion[idd_mula] = "Перевозит ресурсы между грузовыми портами"
				dron_descripcion[idd_reconstructor] = "Восстанавливает разрушенные здания"
				dron_descripcion[idd_reparador] = "Ремонтирует повреждённые здания"
				dron_descripcion[idd_tanque] = "Тяжёлая осадная единица, стреляющая взрывчаткой и наносящая урон вокруг себя"
				dron_descripcion[idd_titan] = "Максимальная наземная единица, ведущая дальнобойный взрывной обстрел. Не атакует воздушные единицы"
				dron_nombre[idd_arana] = "Паук"
				dron_nombre[idd_barco] = "Катер"
				dron_nombre[idd_bombardero] = "Бомбардировщик"
				dron_nombre[idd_destructor] = "Эсминец"
				dron_nombre[idd_helicoptero] = "Вертолёт"
				dron_nombre[idd_kamikaze] = "Камикадзе"
				dron_nombre[idd_minero] = "Шахтёр"
				dron_nombre[idd_mula] = "Мул"
				dron_nombre[idd_reconstructor] = "Реконструктор"
				dron_nombre[idd_reparador] = "Ремонтный дрон"
				dron_nombre[idd_tanque] = "Танк"
				dron_nombre[idd_titan] = "Титан"
			#endregion
			#region EDIFICIO
				edificio_descripcion[id_almacen] = "Хранит и распределяет ресурсы для последующего использования"
				edificio_descripcion[id_antena] = "Он отправляет и принимает данные от процессора с определенной частотой"
				edificio_descripcion[id_bateria] = "Накапливает избыток энергии, чтобы использовать его позже"
				edificio_descripcion[id_bomba_de_evaporacion] = "Медленно добывает воду через испарение"
				edificio_descripcion[id_bomba_hidraulica] = "Добывает жидкости из земли, используя энергию. На льду добывает воду, но при этом должен сжигать уголь или зажигательную смесь"
				edificio_descripcion[id_cable] = "Подключает соседние здания к энергосети"
				edificio_descripcion[id_cinta_grande] = "Перевозит дронов между фабриками"
				edificio_descripcion[id_cinta_rapida] = "Улучшенная версия конвейера, перемещает предметы быстрее"
				edificio_descripcion[id_cinta_transportadora] = "Перемещает ресурсы из одного места в другое"
				edificio_descripcion[id_cinta_reforzada] = "Более прочный конвейер, принимает предметы только сзади или с другого укреплённого конвейера"
				edificio_descripcion[id_cinta_rapida_reforzada] = "Более прочный быстрый конвейер, принимает предметы только сзади или с другого укреплённого конвейера"
				edificio_descripcion[id_cruce] = "Позволяет двум линиям конвейеров пересекаться"
				edificio_descripcion[id_deposito] = "Хранит большие объёмы жидкости"
				edificio_descripcion[id_energia_infinita] = "Производит энергию с помощью магии"
				edificio_descripcion[id_enrutador] = "Распределяет ресурсы в трёх направлениях"
				edificio_descripcion[id_ensambladora] = "Использует медь и пластик для производства Компонентов"
				edificio_descripcion[id_extractor_atmosferico] = "Добывает воду из атмосферы, идеально для местности, где её трудно достать"
				edificio_descripcion[id_fabrica_de_concreto] = "Производит бетон из камня, воды и любого песка"
				edificio_descripcion[id_fabrica_de_drones] = "Создаёт небольших дронов, используя ресурсы и энергию"
				edificio_descripcion[id_fabrica_de_drones_grande] = "Позволяет создавать более крупных дронов, используя кислоту"
				edificio_descripcion[id_fabrica_de_lubricante] = "Создаёт смазку из нефти, полезна для ускорения буров и турелей"
				edificio_descripcion[id_generador] = "Производит энергию, сжигая любое топливо"
				edificio_descripcion[id_generador_geotermico] = "Производит энергию, испаряя воду. Должен быть построен на лаве"
				edificio_descripcion[id_horno] = "Использует топливо и сырьё для производства бронзы, стали, стекла и алюминия"
				edificio_descripcion[id_horno_de_lava] = "Похожа на обычную печь, но использует жар лавы для более быстрой плавки"
				edificio_descripcion[id_horno_electrico] = "Плавит медь, железо, песок или глинозём, потребляя большое количество энергии"
				edificio_descripcion[id_lanzallamas] = "Сжигает врагов, используя горючие ресурсы. Можно усилить нефтью"
				edificio_descripcion[id_laser] = "Стреляет постоянным лазером, урон которого зависит от доступной энергии"
				edificio_descripcion[id_liquido_infinito] = "Производит выбранную жидкость с помощью магии"
				edificio_descripcion[id_memoria] = "Позволяет хранить до 128 значений"
				edificio_descripcion[id_mensaje] = "Позволяет писать сообщения"
				edificio_descripcion[id_mina] = "Устанавливается на месте и взрывается, когда наземные враги проходят сверху"
				edificio_descripcion[id_modulo] = "Улучшает характеристики здания"
				edificio_descripcion[id_mortero] = "Стреляет взрывчаткой на большую дистанцию. Можно улучшить зажигательной смесью. Не атакует воздушные единицы"
				edificio_descripcion[id_muro] = "Блокирует выстрелы врагов, пропуская выстрелы вашей обороны"
				edificio_descripcion[id_muro_reforzado] = "Улучшенная версия стены, прочнее и лучше"
				edificio_descripcion[id_nucleo] = "Командный центр. Здесь хранятся все ресурсы, и его нужно защищать любой ценой"
				edificio_descripcion[id_onda_de_choque] = "Накапливает и высвобождает мощную ударную волну, которая наносит урон и замедляет всех врагов в радиусе"
				edificio_descripcion[id_overflow] = "Отводит ресурсы в стороны, когда впереди нет места"
				edificio_descripcion[id_panel_solar] = "Производит чистую энергию из солнечного света"
				edificio_descripcion[id_pantalla] = "Позволяет рисовать изображения, отправленные с процессора"
				edificio_descripcion[id_perforadora_de_petroleo] = "Производит нефть в обмен на большое количество энергии"
				edificio_descripcion[id_planta_de_enriquecimiento] = "Перерабатывает уран, потребляя большое количество воды и энергии"
				edificio_descripcion[id_planta_de_reciclaje] = "Возвращает часть ресурсов из уничтоженных поблизости врагов и зданий"
				edificio_descripcion[id_planta_desalinizadora] = "Очищает солёную воду, извлекая соль и пресную воду"
				edificio_descripcion[id_planta_nuclear] = "Потребляет обогащённый уран и много воды, чтобы производить много энергии"
				edificio_descripcion[id_planta_quimica] = "Производит и перерабатывает различные ресурсы, связанные с кислотой"
				edificio_descripcion[id_procesador] = "Выполняет логические инструкции"
				edificio_descripcion[id_puerto_de_carga] = $"Добавляет до {PUERTO_CARGA_INSTRUCCIONES} инструкций перевозки для дронов-мулов"
				edificio_descripcion[id_recurso_infinito] = "Производит ресурсы с помощью магии"
				edificio_descripcion[id_refineria_de_metales] = "Перерабатывает медный песок, железный песок или необработанный уран с помощью кислоты"
				edificio_descripcion[id_refineria_de_petroleo] = "С помощью фракционной перегонки извлекает из нефти пластик, зажигательную смесь и серу"
				edificio_descripcion[id_rifle] = "Бронебойная оборона, стреляет бронзой, сталью или ураном"
				edificio_descripcion[id_selector] = "Пропускает один определённый ресурс, отводя остальные в стороны"
				edificio_descripcion[id_silo_de_misiles] = "Позволяет создавать и запускать ракеты"
				edificio_descripcion[id_taladro] = "Добывает медь, железо и уголь. Можно усилить смазкой"
				edificio_descripcion[id_taladro_de_explosion] = "Использует взрывчатку, чтобы добыть по одному ресурсу с каждой пригодной клетки в своей области"
				edificio_descripcion[id_taladro_electrico] = "Улучшенный бур, который также добывает камень и песок, но потребляет энергию. Можно усилить смазкой"
				edificio_descripcion[id_torre_basica] = "Простая оборона, может стрелять медью, железом или пластиком"
				edificio_descripcion[id_torre_de_alta_tension] = "Соединяет энергосети на больших расстояниях"
				edificio_descripcion[id_torre_reparadora] = "Ремонтирует соседние здания, используя энергию"
				edificio_descripcion[id_triturador] = "Дробит каждый вид камня в свой песок, сульфатную породу — в серу, а боксит — в глинозём. Смазка ускоряет работу"
				edificio_descripcion[id_tuberia] = "Соединяет строения, чтобы переносить между ними жидкости"
				edificio_descripcion[id_tuberia_subterranea] = "Соединяет сети жидкостей под землёй"
				edificio_descripcion[id_tunel] = "Соединяется под землёй с другим тоннелем, чтобы передавать ресурсы между ними"
				edificio_descripcion[id_tunel_salida] = "Соединяется под землёй с другим тоннелем, чтобы передавать ресурсы между ними"
				edificio_descripcion[id_turbina] = "Производит энергию из топлива и воды"
				edificio_nombre[id_almacen] = "Склад"
				edificio_nombre[id_antena] = "Антенна"
				edificio_nombre[id_bateria] = "Батарея"
				edificio_nombre[id_bomba_de_evaporacion] = "Испаряющий насос"
				edificio_nombre[id_bomba_hidraulica] = "Гидравлический насос"
				edificio_nombre[id_cable] = "Кабель"
				edificio_nombre[id_cinta_grande] = "Крупный конвейер"
				edificio_nombre[id_cinta_rapida] = "Быстрый конвейер"
				edificio_nombre[id_cinta_transportadora] = "Конвейер"
				edificio_nombre[id_cinta_reforzada] = "Укреплённый конвейер"
				edificio_nombre[id_cinta_rapida_reforzada] = "Укреплённый быстрый конвейер"
				edificio_nombre[id_cruce] = "Перекрёсток"
				edificio_nombre[id_deposito] = "Хранилище"
				edificio_nombre[id_energia_infinita] = "Бесконечная энергия"
				edificio_nombre[id_enrutador] = "Распределитель"
				edificio_nombre[id_ensambladora] = "Сборщик"
				edificio_nombre[id_extractor_atmosferico] = "Атмосферный экстрактор"
				edificio_nombre[id_fabrica_de_concreto] = "Бетонный завод"
				edificio_nombre[id_fabrica_de_drones] = "Фабрика дронов"
				edificio_nombre[id_fabrica_de_drones_grande] = "Крупный завод дронов"
				edificio_nombre[id_fabrica_de_lubricante] = "Завод смазки"
				edificio_nombre[id_generador] = "Генератор"
				edificio_nombre[id_generador_geotermico] = "Геотермальный генератор"
				edificio_nombre[id_horno] = "Печь"
				edificio_nombre[id_horno_de_lava] = "Лавовая печь"
				edificio_nombre[id_horno_electrico] = "Электрическая печь"
				edificio_nombre[id_lanzallamas] = "Огнемёт"
				edificio_nombre[id_laser] = "Лазер"
				edificio_nombre[id_liquido_infinito] = "Бесконечная жидкость"
				edificio_nombre[id_memoria] = "Память"
				edificio_nombre[id_mensaje] = "Сообщение"
				edificio_nombre[id_mina] = "Мина"
				edificio_nombre[id_modulo] = "Модуль"
				edificio_nombre[id_mortero] = "Миномёт"
				edificio_nombre[id_muro] = "Стена"
				edificio_nombre[id_muro_reforzado] = "Укреплённая стена"
				edificio_nombre[id_nucleo] = "Ядро"
				edificio_nombre[id_onda_de_choque] = "Ударная волна"
				edificio_nombre[id_overflow] = "Переполнение"
				edificio_nombre[id_panel_solar] = "Солнечная панель"
				edificio_nombre[id_pantalla] = "Экран"
				edificio_nombre[id_perforadora_de_petroleo] = "Нефтяная буровая"
				edificio_nombre[id_planta_de_enriquecimiento] = "Завод Обогащения"
				edificio_nombre[id_planta_de_reciclaje] = "Перерабатывающий завод"
				edificio_nombre[id_planta_desalinizadora] = "Опреснительная установка"
				edificio_nombre[id_planta_nuclear] = "Атомная станция"
				edificio_nombre[id_planta_quimica] = "Химический завод"
				edificio_nombre[id_procesador] = "Процессор"
				edificio_nombre[id_puerto_de_carga] = "Порт погрузки"
				edificio_nombre[id_recurso_infinito] = "Бесконечный ресурс"
				edificio_nombre[id_refineria_de_metales] = "Металлургический завод"
				edificio_nombre[id_refineria_de_petroleo] = "Нефтеперерабатывающий завод"
				edificio_nombre[id_rifle] = "Винтовка"
				edificio_nombre[id_selector] = "Селектор"
				edificio_nombre[id_silo_de_misiles] = "Ракетный Силос"
				edificio_nombre[id_taladro] = "Бур"
				edificio_nombre[id_taladro_de_explosion] = "Взрывной бур"
				edificio_nombre[id_taladro_electrico] = "Электрический бур"
				edificio_nombre[id_torre_basica] = "Базовая турель"
				edificio_nombre[id_torre_de_alta_tension] = "Высоковольтная башня"
				edificio_nombre[id_torre_reparadora] = "Ремонтная башня"
				edificio_nombre[id_triturador] = "Дробитель"
				edificio_nombre[id_tuberia] = "Труба"
				edificio_nombre[id_tuberia_subterranea] = "Подземная труба"
				edificio_nombre[id_tunel] = "Тоннель"
				edificio_nombre[id_tunel_salida] = "Выход тоннеля"
				edificio_nombre[id_turbina] = "Турбина"
			#endregion
			#region LIQUIDOS
				liquido_nombre[idl_acido] = "Кислота"
				liquido_nombre[idl_agua] = "Вода"
				liquido_nombre[idl_agua_salada] = "Солёная вода"
				liquido_nombre[idl_lava] = "Лава"
				liquido_nombre[idl_lubricante] = "Смазка"
				liquido_nombre[idl_petroleo] = "Нефть"
			#endregion
			misiles_descripcion[0] = "Простая управляемая ракета"
			misiles_descripcion[1] = "Уничтожает область множественными взрывами"
			misiles_descripcion[2] = "Уничтожает вражескую базу и мгновенно выигрывает матч"
			misiles_nombre[0] = "Крылатая ракета"
			misiles_nombre[1] = "Кассетная ракета"
			misiles_nombre[2] = "Ядерная ракета"
			objetivos_nombre[idm_conseguir] = "получить"
			objetivos_nombre[idm_tener_acumulado] = "иметь на складе"
			objetivos_nombre[idm_construir] = "построить"
			objetivos_nombre[idm_tener_construido] = "иметь построенным"
			objetivos_nombre[idm_sobrevivir_oleadas] = "пережить"
			objetivos_nombre[idm_sin_objetivo] = "без цели"
			objetivos_nombre[idm_apretar_ADWS] = "нажать ADWS"
			objetivos_nombre[idm_cargar_edificio] = "загрузить здание"
			objetivos_nombre[idm_destruir_edificio] = "уничтожить здание"
			planta_quimica_descripcion[0] = "Потребляет серу и энергию для производства кислоты"
			planta_quimica_descripcion[1] = "Использует зажигательный состав и кислоту для производства взрывчатки"
			planta_quimica_descripcion[2] = "Использует кислоту, медь и энергию для производства батарей"
			planta_quimica_receta[0] = "Кислота"
			planta_quimica_receta[1] = "Взрывчатка"
			planta_quimica_receta[2] = "Батареи"
			#region Procesador
				procesador_instrucciones_nombre[0] = "Продолжить"
				procesador_instrucciones_nombre[1] = "Назначить переменную"
				procesador_instrucciones_nombre[2] = "Операции с одной переменной"
				procesador_instrucciones_nombre[3] = "Операции с двумя переменными"
				procesador_instrucciones_nombre[4] = "Перейти к строке"
				procesador_instrucciones_nombre[5] = "Чтение информации о здании"
				procesador_instrucciones_nombre[6] = "Управление зданием"
				procesador_instrucciones_nombre[7] = "Чтение данных из памяти"
				procesador_instrucciones_nombre[8] = "Запись данных в память"
				procesador_instrucciones_nombre[9] = "Отрисовка на экран"
				procesador_instrucciones_descripcion = [
					"Эта инструкция ничего не делает и используется для задержки процессора",
					"Эта инструкция позволяет присвоить значение (число или текст) переменной процессора",
					"Эта инструкция позволяет изменять переменную процессора",
					"Эта инструкция позволяет выполнять операции с двумя переменными процессора и получать результат",
					"Эта инструкция имеет условие, при выполнении которого цикл обработки переходит на выбранную строку",
					"Эта инструкция считывает информацию с одного из зданий, связанных с процессором",
					"Эта инструкция позволяет управлять одним из зданий, связанных с процессором",
					"Эта инструкция позволяет считывать переменную из другого процессора или памяти",
					"Эта инструкция позволяет записывать переменную в другой процессор, сообщение или память",
					"Эта инструкция позволяет отправлять команды рисования на подключённый экран"]
				procesador_nombres_1var = ["синус", "косинус", "тангенс", "случайное", "пол", "округлить", "потолок", "квадрат", "квадратный корень", "пи"]
				procesador_nombres_2var = [" + ", " - ", " * ", " / ", " целочисленное деление ", " модуль ", " или ", " и ", " исключающее или ", " << ", " >> ", " степень "]
				procesador_nombres_draw = ["Очистить", "Печать", "Цвет RGB", "Цвет HSV", "Прямоугольник", "Линия", "Треугольник", "Круг", "Текст", "Точка"]
				procesador_nombres_read_data = ["включено", "заряд", "тип жидкости", "жидкости хранится", "ёмкость жидкости", "производство жидкости", "потребление жидкости", "энергии хранится", "ёмкость энергии", "энергии произведено", "энергии потреблено", "mode", "select"]
			#endregion
			#region RECURSOS
				recurso_descripcion[idr_acero] = "Полезный ресурс для строительства средней инфраструктуры."
				recurso_descripcion[idr_arena] = "Необходима для производства стекла и бетона."
				recurso_descripcion[idr_arena_cuprica] = "Можно использовать как песок для производства бетона или переработать кислотой в металлургическом заводе для получения меди."
				recurso_descripcion[idr_arena_ferrica] = "Можно использовать как песок для производства бетона или переработать кислотой в металлургическом заводе для получения железа."
				recurso_descripcion[idr_azufre] = "Незаменима для производства кислоты в химическом заводе."
				recurso_descripcion[idr_bateria] = "Необходима для производства всех типов дронов."
				recurso_descripcion[idr_bronce] = "Полезный ресурс для строительства средней инфраструктуры."
				recurso_descripcion[idr_carbon] = "Базовое топливо. Используется в печах и генераторах."
				recurso_descripcion[idr_cobre] = "Базовый ресурс, необходимый для первых зданий. Может быть переработан в бронзу."
				recurso_descripcion[idr_compuesto_incendiario] = "Продвинутое топливо, эффективнее и долговечнее угля."
				recurso_descripcion[idr_concreto] = "Используется для строительства средней инфраструктуры."
				recurso_descripcion[idr_electronicos] = "Используется для производства дронов, продвинутых зданий и зданий обработки."
				recurso_descripcion[idr_explosivo] = "Взрывчатый ресурс, используется как боеприпас или для тяжёлой добычи."
				recurso_descripcion[idr_hierro] = "Базовый ресурс, необходимый для ранних зданий."
				recurso_descripcion[idr_modulos] = "Исследуйте модули и постройте два сборщика рядом, чтобы начать их производство"
				recurso_descripcion[idr_piedra] = "Необходима для производства бетона. Может быть измельчена в песок."
				recurso_descripcion[idr_piedra_cuprica] = "Можно использовать как обычный камень или измельчить в медный песок для получения меди."
				recurso_descripcion[idr_piedra_ferrica] = "Можно использовать как камень или измельчить в железный песок для получения железа."
				recurso_descripcion[idr_piedra_sulfatada] = "Можно использовать как камень или измельчить для получения серы."
				recurso_descripcion[idr_plastico] = "Лёгкий материал, используется в производстве дронов."
				recurso_descripcion[idr_sal] = "Полезный ресурс для улучшения других промышленных процессов, таких как химический завод, нефтепереработка и производство стекла"
				recurso_descripcion[idr_vidrio] = "Используется в тяжёлой инфраструктуре, оптике и химических процессах"
				recurso_descripcion[idr_uranio_bruto] = "Необработанный уран. Можно переработать на обогащённый и обеднённый."
				recurso_descripcion[idr_uranio_empobrecido] = "Уран-238. Используется на АЭС и как боеприпас."
				recurso_descripcion[idr_uranio_enriquecido] = "Уран-235. Используется для производства энергии на АЭС."
				recurso_descripcion[idr_bauxita] = "Порода, которую можно измельчить для получения глинозёма."
				recurso_descripcion[idr_alumina] = "Абразивный песок. В печи даёт алюминий, в бурах повышает добычу, а также подходит как песок для бетона."
				recurso_descripcion[idr_aluminio] = "Лёгкий материал для высокотехнологичных конструкций и постройки воздушных и морских дронов"
				recurso_nombre[idr_acero] = "Сталь"
				recurso_nombre[idr_arena] = "Песок"
				recurso_nombre[idr_arena_cuprica] = "Медный песок"
				recurso_nombre[idr_arena_ferrica] = "Железный песок"
				recurso_nombre[idr_azufre] = "Сера"
				recurso_nombre[idr_bateria] = "Батарея"
				recurso_nombre[idr_bronce] = "Бронза"
				recurso_nombre[idr_carbon] = "Уголь"
				recurso_nombre[idr_cobre] = "Медь"
				recurso_nombre[idr_compuesto_incendiario] = "Зажигательная смесь"
				recurso_nombre[idr_concreto] = "Бетон"
				recurso_nombre[idr_electronicos] = "Компонент"
				recurso_nombre[idr_explosivo] = "Взрывчатка"
				recurso_nombre[idr_hierro] = "Железо"
				recurso_nombre[idr_modulos] = "Модули"
				recurso_nombre[idr_piedra] = "Камень"
				recurso_nombre[idr_piedra_cuprica] = "Медная порода"
				recurso_nombre[idr_piedra_ferrica] = "Железная порода"
				recurso_nombre[idr_piedra_sulfatada] = "Сульфатная порода"
				recurso_nombre[idr_plastico] = "Пластик"
				recurso_nombre[idr_sal] = "Соль"
				recurso_nombre[idr_vidrio] = "Стекло"
				recurso_nombre[idr_uranio_bruto] = "Необработанный уран"
				recurso_nombre[idr_uranio_empobrecido] = "Обеднённый уран"
				recurso_nombre[idr_uranio_enriquecido] = "Обогащённый уран"
				recurso_nombre[idr_bauxita] = "Боксит"
				recurso_nombre[idr_alumina] = "Глинозём"
				recurso_nombre[idr_aluminio] = "Алюминий"
			#endregion
			#region TERRENO
				terreno_nombre[idt_agua] = "Вода"
				terreno_nombre[idt_agua_profunda] = "Глубокая вода"
				terreno_nombre[idt_agua_salada] = "Солёная вода"
				terreno_nombre[idt_agua_salada_profunda] = "Глубокая солёная вода"
				terreno_nombre[idt_arena] = "Песок"
				terreno_nombre[idt_basalto] = "Базальт"
				terreno_nombre[idt_basalto_sulfatado] = "Сульфатный базальт"
				terreno_nombre[idt_bauxita] = "Боксит"
				terreno_nombre[idt_ceniza] = "Пепел"
				terreno_nombre[idt_hielo] = "Лёд"
				terreno_nombre[idt_lava] = "Лава"
				terreno_nombre[idt_nieve] = "Снег"
				terreno_nombre[idt_pared_de_arena] = "Песчаная стена"
				terreno_nombre[idt_pared_de_nieve] = "Снежная стена"
				terreno_nombre[idt_pared_de_pasto] = "Травяная стена"
				terreno_nombre[idt_pared_de_piedra] = "Каменная стена"
				terreno_nombre[idt_pasto] = "Трава"
				terreno_nombre[idt_petroleo] = "Нефть"
				terreno_nombre[idt_piedra] = "Камень"
				terreno_nombre[idt_piedra_cuprica] = "Медная порода"
				terreno_nombre[idt_piedra_ferrica] = "Железный камень"
				terreno_nombre[idt_salar] = "Солончак"
			#endregion
			variable_struct_set(L, "abrir_en_LAN", "Открыть в LAN")
			variable_struct_set(L, "activado", "Включено")
			variable_struct_set(L, "ajustes", "Настройки")
			variable_struct_set(L, "aliado", "СОЮЗНИК")
			variable_struct_set(L, "almacen", "Хранилище")
			variable_struct_set(L, "almacen_acepta", "Принимает")
			variable_struct_set(L, "almacen_acepta_todo", "Принимает всё")
			variable_struct_set(L, "almacen_almacen", "Хранилище")
			variable_struct_set(L, "almacen_combustion", "Сгорание")
			variable_struct_set(L, "almacen_consumiendo", "Потребляет")
			variable_struct_set(L, "almacen_de_su_capacidad", "своей мощности")
			variable_struct_set(L, "almacen_entrega", "Выдаёт")
			variable_struct_set(L, "almacen_entrega_todo", "Выдаёт всё")
			variable_struct_set(L, "almacen_funcionando_al", "Работает на")
			variable_struct_set(L, "almacen_proceso", "Процесс")
			variable_struct_set(L, "almacen_produciendo", "Производит")
			variable_struct_set(L, "almacen_recursos_disponibles", "Доступные ресурсы")
			variable_struct_set(L, "almacen_sin_receta", "Нет рецепта")
			variable_struct_set(L, "almacen_sin_recursos", "Нет ресурсов")
			variable_struct_set(L, "almacen_total", "Всего")
			variable_struct_set(L, "archivo_obsoleto", "Ошибка\n\nустаревший файл")
			variable_struct_set(L, "autoguardado", "Автоматическое сохранение")
			variable_struct_set(L, "buscar_servidores_en_LAN", "Поиск серверов в LAN")
			variable_struct_set(L, "campanna_abandonar", "Отменить атаку")
			variable_struct_set(L, "campanna_bajo_ataque", "Территория под атакой!")
			variable_struct_set(L, "campanna_botin", "Добыча")
			variable_struct_set(L, "campanna_capital_enemiga", "Вражеская столица")
			variable_struct_set(L, "campanna_ceder", "Сдать территорию")
			variable_struct_set(L, "campanna_costo", "Стоимость атаки")
			variable_struct_set(L, "campanna_defender", "Защищать")
			variable_struct_set(L, "campanna_derrota", "Наше центральное ядро захвачено!\nВы проиграли")
			variable_struct_set(L, "campanna_en_curso", "Идёт атака")
			variable_struct_set(L, "campanna_entrar", "Войти")
			variable_struct_set(L, "campanna_mejora", "Улучшение")
			variable_struct_set(L, "campanna_mejorar", "Улучшить")
			variable_struct_set(L, "campanna_mision", "Требуется территория")
			variable_struct_set(L, "campanna_pasar_turno", "Завершить ход")
			variable_struct_set(L, "campanna_produccion", "Производство")
			variable_struct_set(L, "campanna_reiniciar", "Начать кампанию заново")
			variable_struct_set(L, "campanna_requisitos", "Требуемые технологии")
			variable_struct_set(L, "campanna_territorio_enemigo", "Вражеская территория")
			variable_struct_set(L, "campanna_turno", "Ход")
			variable_struct_set(L, "campanna_tutorial_abrir", "Миссия 1 выполнена! Каждая завоёванная территория будет приносить ресурсы: используйте их, чтобы изучать технологии и завоёвывать новые. Осторожно, враги расширяются.")
			variable_struct_set(L, "campanna_tutorial_atacar", "Теперь атакуем миссию 2.")
			variable_struct_set(L, "campanna_tutorial_cerrar", "У вас есть всё нужное для миссии 2. Вернитесь к планете.")
			variable_struct_set(L, "campanna_tutorial_horno", "Изучите Печь: она выплавляет бронзу, сталь и стекло.")
			variable_struct_set(L, "campanna_tutorial_rifle", "Изучите Винтовку: более мощную оборонительную башню.")
			variable_struct_set(L, "campanna_tutorial_turno", "Недостаточно ресурсов, завершите ход, чтобы произвести больше.")
			variable_struct_set(L, "campanna_victoria", "Центральное ядро врага захвачено! Они больше не будут нам мешать.")
			variable_struct_set(L, "cancelar", "Отмена")
			variable_struct_set(L, "carga", "Груз")
			variable_struct_set(L, "cargar_partida", "Загрузить игру")
			variable_struct_set(L, "cargar_plano", "Загрузить чертеж")
			variable_struct_set(L, "conectando", "Подключение")
			variable_struct_set(L, "conectarse_a", "Подключиться к")
			variable_struct_set(L, "construir_combinar_liquidos", "Нельзя смешивать жидкости")
			variable_struct_set(L, "construir_enemigos_cerca", "Слишком близко враги!")
			variable_struct_set(L, "construir_hielo_combustible", "На льду должен сжигать уголь или зажигательную смесь")
			variable_struct_set(L, "construir_ocupado", "Участок занят")
			variable_struct_set(L, "construir_recursos_insuficientes", "Недостаточно ресурсов")
			variable_struct_set(L, "construir_sobre_agua", "Должно быть построено на воде")
			variable_struct_set(L, "construir_sobre_agua_lava", "Должно быть построено на воде, нефти, лаве или льду")
			variable_struct_set(L, "construir_sobre_lava", "Должно быть построено на лаве")
			variable_struct_set(L, "construir_sobre_minerales", "Должно быть построено на минералах")
			variable_struct_set(L, "construir_sobre_minerales_piedra", "Должно быть построено на минералах, камне или песке")
			variable_struct_set(L, "construir_sobre_salar", "Нельзя построить на солончаке")
			variable_struct_set(L, "construir_terreno_hielo", "Слишком нестабильная поверхность")
			variable_struct_set(L, "construir_terreno_invalido", "Непригодный участок")
			variable_struct_set(L, "construir_zona_enemigos", "Зона появления врагов")
			variable_struct_set(L, "continuar", "Продолжать")
			variable_struct_set(L, "controles", "Элементы управления")
			variable_struct_set(L, "cuevas", "Пещеры")
			variable_struct_set(L, "desactivado", "Выключено")
			variable_struct_set(L, "descargar_para_jugar_en_LAN", "Скачать для игры по LAN")
			variable_struct_set(L, "desierto", "Пустыня")
			variable_struct_set(L, "dificil", "Сложная")
			variable_struct_set(L, "dificultad", "Сложность")
			variable_struct_set(L, "editar_desde_adentro", "Редактировать изнутри")
			variable_struct_set(L, "editor_Reemplazar", "Заменить")
			variable_struct_set(L, "editor_activar_oleadas", "Активировать волны")
			variable_struct_set(L, "editor_add", "Добавить")
			variable_struct_set(L, "editor_add_contorno", "Добавить контур")
			variable_struct_set(L, "editor_add_manchas", "Добавить пятна")
			variable_struct_set(L, "editor_add_text", "Добавить текст")
			variable_struct_set(L, "editor_al_rededor", "Вокруг")
			variable_struct_set(L, "editor_amplitud", "амплитуда")
			variable_struct_set(L, "editor_apertura", "Размыкание")
			variable_struct_set(L, "editor_aplanar", "Выровнять")
			variable_struct_set(L, "editor_aplanar_con", "Выровнять с помощью")
			variable_struct_set(L, "editor_automata", "Автомат")
			variable_struct_set(L, "editor_bioma", "Биом")
			variable_struct_set(L, "editor_borde", "Границы")
			variable_struct_set(L, "editor_borrar_menas", "Удалить жилы")
			variable_struct_set(L, "editor_cambiar_base", "Изменить позицию базы")
			variable_struct_set(L, "editor_cambiar_oleadas", "Включить / Выключить волны")
			variable_struct_set(L, "editor_cambiar_zona", "Изменить зону появления врагов")
			variable_struct_set(L, "editor_carga_inicial", "Начальная загрузка")
			variable_struct_set(L, "editor_cargar", "Загрузить карту")
			variable_struct_set(L, "editor_cierre", "Замыкание")
			variable_struct_set(L, "editor_clic", "ЛКМ чтобы")
			variable_struct_set(L, "editor_clic_aplicar", "Клик для применения")
			variable_struct_set(L, "editor_con", "на")
			variable_struct_set(L, "editor_configuracion", "Настройки")
			variable_struct_set(L, "editor_contorno", "Контур")
			variable_struct_set(L, "editor_cualquiera", "любой")
			variable_struct_set(L, "editor_de", "из")
			variable_struct_set(L, "editor_del_islas", "Удалить острова")
			variable_struct_set(L, "editor_del_manchas", "Удалить пятна")
			variable_struct_set(L, "editor_del_tiempo", "времени")
			variable_struct_set(L, "editor_desactivar_oleadas", "Деактивировать волны")
			variable_struct_set(L, "editor_cronometro", "Таймер")
			variable_struct_set(L, "editor_edificios_disponibles", "доступные здания")
			variable_struct_set(L, "editor_editar_mapa", "Редактировать карту")
			variable_struct_set(L, "editor_el", "")
			variable_struct_set(L, "editor_eliminar_objetivo", "Удалить цель")
			variable_struct_set(L, "editor_generar_terreno", "Сгенерировать ландшафт")
			variable_struct_set(L, "editor_guardar", "Сохранить карту")
			variable_struct_set(L, "editor_ignorar", "Игнорировать")
			variable_struct_set(L, "editor_intentos", "попыток")
			variable_struct_set(L, "editor_iteraciones", "итераций")
			variable_struct_set(L, "editor_luego_de", "после")
			variable_struct_set(L, "editor_manchas", "Пятна ландшафта")
			variable_struct_set(L, "editor_marcar_tiles", "Отметить клетки")
			variable_struct_set(L, "editor_mas_pequenas", "меньше чем")
			variable_struct_set(L, "editor_menas", "Жилы ресурсов")
			variable_struct_set(L, "editor_mostrar", "показать")
			variable_struct_set(L, "editor_mover_a", "Переместить в")
			variable_struct_set(L, "editor_mover_camara", "Переместить камеру")
			variable_struct_set(L, "editor_multiplicador_vida", "Множитель здоровья врагов")
			variable_struct_set(L, "editor_next", "далее")
			variable_struct_set(L, "editor_nucleo", "Подготовить ядро")
			variable_struct_set(L, "editor_nucleo_borde", "% от края, враги на")
			variable_struct_set(L, "editor_nucleo_recursos", "доступных клеток меди, железа и угля (0: наземный путь к врагам)")
			variable_struct_set(L, "editor_nuevo_objetivo", "Название цели")
			variable_struct_set(L, "editor_objetivo", "Цель")
			variable_struct_set(L, "editor_objetivos", "Цели")
			variable_struct_set(L, "editor_piedra_fondo", "менять камень под жилой")
			variable_struct_set(L, "editor_prev", "назад")
			variable_struct_set(L, "editor_primera_ronda", "Время первой волны")
			variable_struct_set(L, "editor_reemplazar", "заменить")
			variable_struct_set(L, "editor_rellenar", "Заполнить")
			variable_struct_set(L, "editor_repetir", "повторить")
			variable_struct_set(L, "editor_ruido", "Шум")
			variable_struct_set(L, "editor_seed", "Сид")
			variable_struct_set(L, "editor_segundos", "с")
			variable_struct_set(L, "editor_siguiente_ronda", "Время между волнами")
			variable_struct_set(L, "editor_size", "размером")
			variable_struct_set(L, "editor_size_map", "Размер карты")
			variable_struct_set(L, "editor_sobre", "на")
			variable_struct_set(L, "editor_spawn_borde", "% от противоположного края,")
			variable_struct_set(L, "editor_texto_victoria", "Текст победы")
			variable_struct_set(L, "editor_veces", "раз на 10 000 клеток")
			variable_struct_set(L, "enciclopedia_aerea", "Воздушная единица")
			variable_struct_set(L, "enciclopedia_combustible", "Топливо для")
			variable_struct_set(L, "enciclopedia_consejos", "Советы")
			variable_struct_set(L, "enciclopedia_construir", "Построить")
			variable_struct_set(L, "enciclopedia_consume", "Потребляет")
			variable_struct_set(L, "enciclopedia_coste_construccion", "Стоимость строительства")
			variable_struct_set(L, "enciclopedia_edificios", "Здания")
			variable_struct_set(L, "enciclopedia_inutil", "Не используется в ядре")
			variable_struct_set(L, "enciclopedia_investigar", "Расследовать")
			variable_struct_set(L, "enciclopedia_necesario_para_construir", "Необходимо для строительства")
			variable_struct_set(L, "enciclopedia_necesario_para_producir", "Необходимо для производства")
			variable_struct_set(L, "enciclopedia_produce", "Производит")
			variable_struct_set(L, "enciclopedia_producido_en", "Производится в")
			variable_struct_set(L, "enciclopedia_recursos", "Ресурсы")
			variable_struct_set(L, "enciclopedia_size", "Размер")
			variable_struct_set(L, "enciclopedia_tecnologia", "технология")
			variable_struct_set(L, "enciclopedia_unidades", "Юниты")
			variable_struct_set(L, "enciclopedia_usado_en", "Используется в")
			variable_struct_set(L, "enciclopedia_vida", "Макс. здоровье")
			variable_struct_set(L, "enemigo", "Враг")
			variable_struct_set(L, "energia_consumida", "Потреблённая энергия")
			variable_struct_set(L, "energia_perdida", "Потерянная энергия")
			variable_struct_set(L, "energia_producida", "Произведённая энергия")
			variable_struct_set(L, "fabricando", "Производство")
			variable_struct_set(L, "facil", "Лёгкая")
			variable_struct_set(L, "falta_tecnologia", "Нет технологии")
			variable_struct_set(L, "flujo_almacenado", "Запасено")
			variable_struct_set(L, "flujo_consumo", "Потребление")
			variable_struct_set(L, "flujo_flujo", "Поток")
			variable_struct_set(L, "flujo_generacion", "Генерация")
			variable_struct_set(L, "flujo_liquido", "жидкость")
			variable_struct_set(L, "flujo_sin_liquido", "Нет жидкости")
			variable_struct_set(L, "game_activar", "Активировать")
			variable_struct_set(L, "game_creando_dron", "Создание")
			variable_struct_set(L, "game_enciclopedia", "Энциклопедия")
			variable_struct_set(L, "game_first_wave", "для первой волны")
			variable_struct_set(L, "game_limite_dron", "Лимит дронов достигнут")
			variable_struct_set(L, "game_next_wave", "для следующей волны")
			variable_struct_set(L, "game_producira", "Будет производить")
			variable_struct_set(L, "game_puerto_carga", "Соединяется с другим портом погрузки")
			variable_struct_set(L, "game_vincular_procesador", "Связывается с любым зданием")
			variable_struct_set(L, "guardado", "Сохранено")
			variable_struct_set(L, "guardar", "Сохранять")
			variable_struct_set(L, "guardar_plano", "Сохранить чертеж")
			variable_struct_set(L, "hotkey", "клавиша")
			variable_struct_set(L, "islas", "Острова")
			variable_struct_set(L, "jugador_ia", "ИИ")
			variable_struct_set(L, "jugadores", "Игроки")
			variable_struct_set(L, "marcar_objetivo", "Установить цель")
			variable_struct_set(L, "medio", "Средняя")
			variable_struct_set(L, "menu_cargar_escenario", "Загрузить карту")
			variable_struct_set(L, "menu_claves", "Песочница")
			variable_struct_set(L, "menu_editor", "Редактор")
			variable_struct_set(L, "menu_grabaciones", "Записи")
			variable_struct_set(L, "menu_grabar", "Запись")
			variable_struct_set(L, "menu_hexdustry", "HEXDUSTRY")
			variable_struct_set(L, "menu_html", "Сниженная производительность в HTML5")
			variable_struct_set(L, "menu_juego_rapido", "Быстрая игра")
			variable_struct_set(L, "menu_mapa", "КАРТА")
			variable_struct_set(L, "menu_mision", "Миссия")
			variable_struct_set(L, "menu_modo_infinito", "Бесконечный режим")
			variable_struct_set(L, "menu_modo_misiones", "Режим миссий")
			variable_struct_set(L, "menu_modo_oleadas", "Режим волн")
			variable_struct_set(L, "menu_nivel_ia", "Уровень ИИ")
			variable_struct_set(L, "menu_numero_oleadas", "Количество волн")
			variable_struct_set(L, "menu_precio_tecnologia", "Цена Технологии")
			variable_struct_set(L, "menu_sin_archivos", "Сценариев пока нет")
			variable_struct_set(L, "menu_sin_blueprints", "Сценариев чертеж нет")
			variable_struct_set(L, "menu_sin_grabaciones", "Записей нет")
			variable_struct_set(L, "menu_sin_limite", "Без ограничений")
			variable_struct_set(L, "menu_size_little", "Маленький")
			variable_struct_set(L, "menu_size_medium", "Середина")
			variable_struct_set(L, "menu_size_large", "Большой")
			variable_struct_set(L, "menu_size_huge", "Huge")
			variable_struct_set(L, "menu_tiempo_limite", "Лимит времени")
			variable_struct_set(L, "menu_tutorial", "Кампания")
			variable_struct_set(L, "misil_listo", "готова")
			variable_struct_set(L, "mision_enemigos", "волн врагов")
			variable_struct_set(L, "mision_tiempo", "Осталось времени")
			variable_struct_set(L, "mision_tiempo_agotado", "Время вышло")
			variable_struct_set(L, "modo_ia", "РЕЖИМ ИИ")
			variable_struct_set(L, "modulo_aturdir", "Длительность оглушения увеличена на 33")
			variable_struct_set(L, "modulo_cadencia", "Скорострельность увеличена на 30")
			variable_struct_set(L, "modulo_canalizar", "Каналы работают на 50%")
			variable_struct_set(L, "modulo_dmg", "Урон увеличен на 30")
			variable_struct_set(L, "modulo_edificio_con_modulo", "В этом здании уже установлен")
			variable_struct_set(L, "modulo_edificio_sin_modulo", "Это здание не поддерживает")
			variable_struct_set(L, "modulo_extraccion", "Скорость добычи увеличена на 40")
			variable_struct_set(L, "modulo_mas_liquido", "Производит на 20% больше")
			variable_struct_set(L, "modulo_menos_electricidad", "Потребление энергии снижено на 25")
			variable_struct_set(L, "modulo_menos_liquido", "Потребление снижено на 25%")
			variable_struct_set(L, "modulo_nuclear", "Автоматически отключает установку при отсутствии")
			variable_struct_set(L, "modulo_nucleo", "Увеличивает максимальное количество союзных дронов каждого типа на 2")
			variable_struct_set(L, "modulo_produccion", "Производит на 30% быстрее")
			variable_struct_set(L, "modulo_reparadora", "Ремонтирует на 20% быстрее")
			variable_struct_set(L, "modulo_sal", "Добывает на 50% больше")
			variable_struct_set(L, "modulo_sin_edificio", "Требуется здание")
			variable_struct_set(L, "multijugador", "Мультиплеер")
			variable_struct_set(L, "nieve", "Снег")
			variable_struct_set(L, "no_se_puede_vaciar", "Невозможно опустошить\nНекоторые здания всё ещё требуют")
			variable_struct_set(L, "nuevo_archivo", "Новый файл")
			variable_struct_set(L, "pausa", "П А У З А")
			variable_struct_set(L, "pausa_UI", "Скрыть интерфейс")
			variable_struct_set(L, "pausa_animacion", "Анимации местности")
			variable_struct_set(L, "pausa_audio", "ЗВУК")
			variable_struct_set(L, "pausa_continuar", "Продолжить")
			variable_struct_set(L, "pausa_graficos", "ГРАФИКА")
			variable_struct_set(L, "pausa_humo", "Дым")
			variable_struct_set(L, "pausa_iluminacion", "Освещение")
			variable_struct_set(L, "pausa_info", "Дополнительная информация")
			variable_struct_set(L, "pausa_interfaz", "ИНТЕРФЕЙС")
			variable_struct_set(L, "pausa_musica", "Музыка")
			variable_struct_set(L, "pausa_partida", "ИГРА")
			variable_struct_set(L, "pausa_red_electrica", "Энергосеть")
			variable_struct_set(L, "pausa_sonido", "Эффекты")
			variable_struct_set(L, "personalizado", "Пользовательская")
			variable_struct_set(L, "praderas", "Луга")
			variable_struct_set(L, "presiona_tecla", "НАЖМИТЕ ЛЮБУЮ КЛАВИШУ")
			variable_struct_set(L, "procesador_add", "Добавить")
			variable_struct_set(L, "procesador_borrar", "Удалить")
			variable_struct_set(L, "procesador_cargar", "Загрузить код")
			variable_struct_set(L, "procesador_clonar", "Клонировать")
			variable_struct_set(L, "procesador_continue", "Продолжить")
			variable_struct_set(L, "procesador_control", "Управление")
			variable_struct_set(L, "procesador_draw", "Рисовать")
			variable_struct_set(L, "procesador_from", "из")
			variable_struct_set(L, "procesador_guardar", "Сохранить код")
			variable_struct_set(L, "procesador_if", "Если")
			variable_struct_set(L, "procesador_into_value_of_cell", "в значение ячейки")
			variable_struct_set(L, "procesador_jump", "переход на строку")
			variable_struct_set(L, "procesador_next_step", "Следующая инструкция")
			variable_struct_set(L, "procesador_of", "из")
			variable_struct_set(L, "procesador_set", "Установить")
			variable_struct_set(L, "procesador_subir", "Вверх")
			variable_struct_set(L, "procesador_to", "в")
			variable_struct_set(L, "procesador_to_set", "для установки")
			variable_struct_set(L, "procesador_to_value_of_cell", "в значение ячейки")
			variable_struct_set(L, "procesador_vincular", "Связать здания")
			variable_struct_set(L, "procesador_write", "Записать")
			variable_struct_set(L, "puerto_carga_a", "в")
			variable_struct_set(L, "puerto_carga_de", "из")
			variable_struct_set(L, "puerto_carga_llevar", "Доставить")
			variable_struct_set(L, "puntaje", "Очки")
			variable_struct_set(L, "puntaje_economia", "Экономика")
			variable_struct_set(L, "puntaje_territorio", "Территория")
			variable_struct_set(L, "puntaje_total", "Всего")
			variable_struct_set(L, "puntaje_tu", "Вы")
			variable_struct_set(L, "recursos_obtenidos", "Полученные ресурсы")
			variable_struct_set(L, "red_bateria", "Батарея")
			variable_struct_set(L, "red_consumo", "Потребление")
			variable_struct_set(L, "red_energia", "энергия")
			variable_struct_set(L, "red_generacion", "Генерация")
			variable_struct_set(L, "red_perdida", "Потери в кабелях")
			variable_struct_set(L, "red_red", "Сеть")
			variable_struct_set(L, "salir", "Выходить")
			variable_struct_set(L, "server_desconectado", "Соединение с сервером потеряно")
			variable_struct_set(L, "server_error_nombre", "Ошибка\n\nВаше имя: \"{0}\" уже используется на этом сервере")
			variable_struct_set(L, "server_error_lleno", "Ошибка\n\nСервер переполнен")
			variable_struct_set(L, "server_expulsado", "Вы были исключены с сервера")
			variable_struct_set(L, "server_jugador_desconectado", "{0} отключился")
			variable_struct_set(L, "server_jugador_expulsado", "{0} был исключён")
			variable_struct_set(L, "server_jugador_ido", "{0} вышел")
			variable_struct_set(L, "server_jugador_unido", "{0} присоединился")
			variable_struct_set(L, "server_muerto", "Сервер был закрыт")
			variable_struct_set(L, "conexion_inestable", "Нестабильное соединение")
			variable_struct_set(L, "show_menu_invertir", "Инвертировать")
			variable_struct_set(L, "show_menu_ningun_liquido", "Нет жидкости")
			variable_struct_set(L, "show_menu_receta", "Рецепт")
			variable_struct_set(L, "show_menu_unidad", "Юнит")
			variable_struct_set(L, "tiempo", "Время")
			variable_struct_set(L, "vaciar", "Опустошить")
			variable_struct_set(L, "volver", "Назад")
			variable_struct_set(L, "win_defensa_derrota", "Территория потеряна")
			variable_struct_set(L, "win_defensa_victoria", "Территория защищена!")
			variable_struct_set(L, "win_derrota", "Поражение")
			variable_struct_set(L, "win_dmg_causado", "Нанесённый урон")
			variable_struct_set(L, "win_dmg_curado", "Восстановленный урон")
			variable_struct_set(L, "win_dmg_recibido", "Полученный урон")
			variable_struct_set(L, "win_drones", "Созданные дроны")
			variable_struct_set(L, "win_drones_perdidos", "Потерянные дроны")
			variable_struct_set(L, "win_edificios", "Построенные здания")
			variable_struct_set(L, "win_edificios_destruidos", "Уничтоженные здания")
			variable_struct_set(L, "win_edificios_perdidos", "Потерянные здания")
			variable_struct_set(L, "win_enemigo_derrota", "Враг устоял")
			variable_struct_set(L, "win_enemigo_victoria", "Территория отбита у врага!")
			variable_struct_set(L, "win_enemigos", "Уничтоженные враги")
			variable_struct_set(L, "win_militar", "Военные")
			variable_struct_set(L, "win_misiones", "Выполненные цели")
			variable_struct_set(L, "win_reintentar", "Повторить")
			variable_struct_set(L, "win_salir", "В меню")
			variable_struct_set(L, "win_seguir_jugando", "Продолжить игру?")
			variable_struct_set(L, "win_tecnologias", "Изученные технологии")
			variable_struct_set(L, "win_tiempo", "Время")
			variable_struct_set(L, "win_victoria", "Победа")
		}
		edi_sort = ordenar_nombres(edificio_nombre, edificio_max)
		rss_sort = ordenar_nombres(recurso_nombre, rss_max)
		dron_sort = ordenar_nombres(dron_nombre, dron_max)
		for(a = 0; a < rss_max; a++)
			recurso_descripcion[a] = string_trim(text_wrap(recurso_descripcion[a], 400))
		for(a = 0; a < dron_max; a++)
			dron_descripcion[a] = string_trim(text_wrap(dron_descripcion[a], 400))
		for(a = 0; a < edificio_max; a++)
			edificio_descripcion[a] = string_trim(text_wrap(edificio_descripcion[a], 400))
		array_set(consejos_texto[CONSEJOS_FIJOS + TIP_CAMPANNA], 0, L.campanna_tutorial_abrir)
		len = array_length(consejos_texto)
		for(a = 0; a < len; a++){
			len_2 = array_length(consejos_texto[a])
			for(b = 0; b < len_2; b++)
				array_set(consejos_texto[a], b, string_trim(consejos_texto[a, b]))
		}
		texto_limpiar_cache()
	}
}
