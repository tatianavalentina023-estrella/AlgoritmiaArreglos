Algoritmo calcular_suma_total
	
	Definir c, acumulador_total Como Entero;
	Definir datos_ingresados Como Entero;
	Dimensionar datos_ingresados[5];
	
	acumulador_total <- 0;
	c <- 0;
	
	Mientras c <= 4 Hacer
		Escribir "Ingrese el número entero correspondiente al índice [", c, "]:";
		Leer datos_ingresados[c];
		
		acumulador_total <- acumulador_total + datos_ingresados[c];
		c <- c + 1;
	FinMientras
	
	Escribir "La sumatoria total de los elementos del arreglo es: ", acumulador_total;
	
FinAlgoritmo