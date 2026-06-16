Algoritmo controlar_existencias_inventario
	
	Definir k, total_items, pos_detectada, umbral_alerta Como Entero;
	Definir inventario_nombres, item_a_localizar Como Caracter;
	Definir cantidades_disponibles Como Entero;
	Definir registrado Como Logico;
	
	Escribir "Determine la cantidad total de artículos que registrará en el sistema:";
	Leer total_items;
	
	Dimensionar inventario_nombres[999];
	Dimensionar cantidades_disponibles[999];
	
	k <- 0;
	Mientras k < total_items Hacer
		Escribir "Escriba la denominación del artículo número ", k + 1, ":";
		Leer inventario_nombres[k];
		
		Escribir "Suministre las unidades en existencia para [", inventario_nombres[k], "]:";
		Leer cantidades_disponibles[k];
		
		k <- k + 1;
	FinMientras
	
	Escribir "Introduzca el nombre del artículo que desea auditar:";
	Leer item_a_localizar;
	
	registrado <- Falso;
	pos_detectada <- -1;
	k <- 0;
	
	Mientras k < total_items Y registrado = Falso Hacer
		Si inventario_nombres[k] = item_a_localizar Entonces
			registrado <- Verdadero;
			pos_detectada <- k;
		FinSi
		k <- k + 1;
	FinMientras
	
	umbral_alerta <- 5;
	
	Si registrado = Verdadero Entonces
		Escribir "Artículo localizado: ", inventario_nombres[pos_detectada];
		Escribir "Unidades en almacén: ", cantidades_disponibles[pos_detectada];
		
		Si cantidades_disponibles[pos_detectada] <= umbral_alerta Entonces
			Escribir "Alerta: El nivel de existencias para este producto es críticamente bajo.";
		SiNo
			Escribir "Estado: El nivel de existencias se encuentra en parámetros normales.";
		FinSi
	SiNo
		Escribir "Error: El artículo ", item_a_localizar, " no figura en el registro de inventario.";
	FinSi
	
FinAlgoritmo