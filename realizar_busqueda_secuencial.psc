Algoritmo realizar_busqueda_secuencial
	
	Definir pos, indice_hallado Como Entero;
	Definir vector_datos, valor_objetivo Como Real;
	Definir se_hallo Como Logico;
	Dimensionar vector_datos[5];
	
	Para pos <- 0 Hasta 4 Con Paso 1 Hacer
		Escribir "Asigne un valor numérico para la posición de almacenamiento ", pos, ":";
		Leer vector_datos[pos];
	FinPara
	
	Escribir "Suministre el número que desea localizar en el sistema:";
	Leer valor_objetivo;
	
	se_hallo <- Falso;
	pos <- 0;
	indice_hallado <- -1; 
	
	Mientras pos <= 4 Y se_hallo = Falso Hacer
		Si vector_datos[pos] = valor_objetivo Entonces
			se_hallo <- Verdadero;
			indice_hallado <- pos;
		FinSi
		pos <- pos + 1;
	FinMientras
	
	Si se_hallo = Verdadero Entonces
		Escribir "El elemento buscado fue localizado con éxito en el índice: ", indice_hallado;
	SiNo
		Escribir "El elemento especificado no coincide con ningún dato del registro.";
	FinSi
	
FinAlgoritmo