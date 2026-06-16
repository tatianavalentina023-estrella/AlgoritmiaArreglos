Algoritmo buscar_valor_maximo
	
	Definir indice Como Entero;
	Definir lista_valores, num_maximo Como Real;
	Dimensionar lista_valores[5];
	
	indice <- 0;
	Mientras indice <= 4 Hacer
		Escribir "Inserte el número para la posición [", indice, "]:";
		Leer lista_valores[indice];
		indice <- indice + 1;
	FinMientras
	
	num_maximo <- lista_valores[0];
	
	indice <- 1;
	Repetir
		Si lista_valores[indice] > num_maximo Entonces
			num_maximo <- lista_valores[indice];
		FinSi
		indice <- indice + 1;
	Hasta Que indice > 4
	
	Escribir "El valor más alto detectado en el arreglo es: ", num_maximo;
	
FinAlgoritmo