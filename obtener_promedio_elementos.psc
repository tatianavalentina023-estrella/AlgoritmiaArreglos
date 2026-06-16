Algoritmo obtener_promedio_elementos
	
	Definir posicion, contador_items Como Entero;
	Definir valores, acumulado_total, media_calculada Como Real;
	Dimensionar valores[5];
	
	contador_items <- 0;
	acumulado_total <- 0;
	posicion <- 0;
	
	Mientras posicion <= 4 Hacer
		Escribir "Ingrese el valor numérico para el registro ", posicion, ":";
		Leer valores[posicion];
		
		acumulado_total <- acumulado_total + valores[posicion];
		contador_items <- contador_items + 1;
		posicion <- posicion + 1;
	FinMientras
	
	media_calculada <- acumulado_total / contador_items;
	
	Escribir "El promedio final de los datos ingresados es: ", media_calculada;
	
FinAlgoritmo