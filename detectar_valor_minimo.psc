Algoritmo detectar_valor_minimo
	
	Definir k Como Entero;
	Definir coleccion_numeros, valor_minimo Como Real;
	Dimensionar coleccion_numeros[5];
	
	Para k <- 0 Hasta 4 Con Paso 1 Hacer
		Escribir "Proporcione el dato numérico para el índice (", k, "):";
		Leer coleccion_numeros[k];
	FinPara
	
	valor_minimo <- coleccion_numeros[0];
	
	k <- 1;
	Mientras k <= 4 Hacer
		Si coleccion_numeros[k] < valor_minimo Entonces
			valor_minimo <- coleccion_numeros[k];
		FinSi
		k <- k + 1;
	FinMientras
	
	Escribir "El número más pequeño de la lista es: ", valor_minimo;
	
FinAlgoritmo