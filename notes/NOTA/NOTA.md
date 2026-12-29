Cuando se actualize cualquier punto que cambie el buffer de guardado de escenarios, HAY que actualizar, cargando con la versión antigua y guardando con la versión nueva, los escenarios que están en datafiles.
No agregar comentarios.
Una función por un script.
Variables temporales usan sufijo _ a menos que sean de un solo caracter (excepto con _x e _y porque x e y están reservadas).
Es más eficiente recorrer ciclos for del final al principio o precalcular el final, a menos que el límite de este ciclo sí dependa de algo variable.
Son más eficientes las funciones nativas que aquellas definidas posteriormente.
Todos los números mágicos deben ser definidos en Create.
Solo exite una única instancia de un único objeto.
Siempre eliminar ambugûedades de formato de variables al definirlas, es decir, no definir arreglos vacíos con [], sino que con array_create(0, <formato>), especial énfasis en structs.
Ningún contexto justifica usar queue o stacks, siempre preferir arrays.
Siempre que el orden dentro de un array no importe, usar array_disorder_push/remove.
Funciones que se llamen una sola vez, (excepto aquellas muy generales como step o step_ia) preferir encapsular en #region, luego para buscarlas en lugar de function <name>, usar #region <name>.
Evitar la función in(), es más lento pero con mejor rendimiento predefinir un arreglo booleano de tag_*.
No agregar ; al final de las líneas.
Las tags_* deben ir en la zona prevista para ellas, a menos de que el código Create las requiera definidas antes.
Dentro de una misma función, declarar todas las variables temporales utilizadas al principio.
Dentro de una misma función, solo reutilizar nombres de variables si son el mismo tipo de dato o struct.
Al declarar variables temporales, hacerlo forzando su tipo de dato (ej: var a = 0, _array = array_create(0, null_edificio))s