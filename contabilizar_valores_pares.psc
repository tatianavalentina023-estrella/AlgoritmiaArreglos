Algoritmo contabilizar_valores_pares
	
	Definir indice_pos, contador_pares Como Entero;
	Definir vector_numerico Como Entero;
	Dimensionar vector_numerico[5];
	
	contador_pares <- 0;
	indice_pos <- 0;
	
	Repetir
		Escribir "Ingrese un número entero para la posición actual (", indice_pos, "):";
		Leer vector_numerico[indice_pos];
		
		Si vector_numerico[indice_pos] mod 2 = 0 Entonces
			contador_pares <- contador_pares + 1;
		FinSi
		
		indice_pos <- indice_pos + 1;
	Hasta Que indice_pos > 4
	
	Escribir "La cantidad de elementos pares registrados es: ", contador_pares;
	
FinAlgoritmo