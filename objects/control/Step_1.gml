if not BROWSER and browser_width > 0 and browser_height > 0 and (browser_width != pantalla_browser_ancho or browser_height != pantalla_browser_alto){
	pantalla_browser_ancho = browser_width
	pantalla_browser_alto = browser_height
	ajustar_pantalla(browser_width, browser_height)
}