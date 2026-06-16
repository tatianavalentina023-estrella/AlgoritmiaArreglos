Algoritmo clasificar_elementos_numericos
	
	Definir fila, columna Como Entero;
	Definir vector_ordenado, pivote Como Real;
	Dimensionar vector_ordenado[5];
	
	fila <- 0;
	Mientras fila <= 4 Hacer
		Escribir "Por favor, digite el componente para el índice [", fila, "]:";
		Leer vector_ordenado[fila];
		fila <- fila + 1;
	FinMientras
	
	fila <- 0;
	Mientras fila <= 3 Hacer
		Para columna <- 0 Hasta 3 Con Paso 1 Hacer
			Si vector_ordenado[columna] > vector_ordenado[columna+1] Entonces
				pivote <- vector_ordenado[columna];
				vector_ordenado[columna] <- vector_ordenado[columna+1];
				vector_ordenado[columna+1] <- pivote;
			FinSi
		FinPara
		fila <- fila + 1;
	FinMientras
	
	Para fila <- 0 Hasta 4 Con Paso 1 Hacer
		Escribir "Índice ordenado ", fila, " contiene el valor: ", vector_ordenado[fila];
	FinPara
	
FinAlgoritmo