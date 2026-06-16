Algoritmo registrar_y_listar_datos
	
	Definir x, arreglo_datos Como Entero;
	Dimensionar arreglo_datos[5];
	
	x <- 0;
	Mientras x <= 4 Hacer
		Escribir "Por favor, ingrese el valor para la posición ", x, ":";
		Leer arreglo_datos[x];
		x <- x + 1;
	FinMientras
	
	Para x <- 0 Hasta 4 Con Paso 1 Hacer
		Escribir "En el índice ", x, " se encuentra almacenado el: ", arreglo_datos[x];
	FinPara
	
FinAlgoritmo