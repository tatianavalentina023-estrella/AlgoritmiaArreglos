Algoritmo registrar_y_mostrar_nombres
	
	Definir pos_actual Como Entero;
	Definir lista_nombres Como Caracter;
	Dimensionar lista_nombres[5];
	
	pos_actual <- 0;
	Mientras pos_actual <= 4 Hacer
		Escribir "Escriba el nombre asignado al índice número ", pos_actual, ":";
		Leer lista_nombres[pos_actual];
		pos_actual <- pos_actual + 1;
	FinMientras
	
	Para pos_actual <- 0 Hasta 4 Con Paso 1 Hacer
		Escribir "En la ubicación ", pos_actual, " se encuentra registrado: ", lista_nombres[pos_actual];
	FinPara
	
FinAlgoritmo