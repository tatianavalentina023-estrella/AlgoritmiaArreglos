Algoritmo administrar_sistema_aprendices
	
	Definir registro_aprendices Como Cadena;
	Definir edades_aprendices, pos, j, seleccion, total_registrados Como Entero;
	Definir edad_maxima, maxima_edad_conteo, edad_exacta_18, rango_jovenes, pos_baja Como Entero;
	Definir suma_de_edades, promedio_de_edades Como Real;
	Definir identidad_nueva, estudiante_buscado, joven_nombre Como Cadena;
	Definir edad_nueva, joven_edad Como Entero;
	Definir se_encontro Como Logico;
	
	Dimensionar registro_aprendices[60];
	Dimensionar edades_aprendices[60];
	
	total_registrados <- 29;
	
	Para pos <- 0 Hasta total_registrados - 1 Con Paso 1 Hacer
		Escribir "Registre el nombre completo del aprendiz número ", pos + 1, ":";
		Leer registro_aprendices[pos];
		Escribir "Ingrese la edad actual de ", registro_aprendices[pos], ":";
		Leer edades_aprendices[pos];
	FinPara
	
	Repetir
		Escribir "1. Listar el informe completo de aprendices";
		Escribir "2. Detectar al aprendiz con la mayor edad registrada";
		Escribir "3. Insertar un nuevo aprendiz en la primera posición (Índice 0)";
		Escribir "4. Contabilizar aprendices que tengan exactamente 18 años";
		Escribir "5. Anexar un nuevo aprendiz al final del listado";
		Escribir "6. Dar de baja (eliminar) a un aprendiz por nombre";
		Escribir "7. Localizar la ubicación de un aprendiz en el sistema";
		Escribir "8. Mostrar únicamente los primeros 10 integrantes";
		Escribir "9. Mostrar los integrantes en el segmento de la posición 11 a la 20";
		Escribir "10. Filtrar registros comprendidos entre los índices 10 y 20";
		Escribir "11. Visualizar aprendices almacenados en índices pares";
		Escribir "12. Generar el módulo de reportes estadísticos avanzados";
		Escribir "13. Finalizar ejecución del programa";
		Escribir "Por favor, elija una acción a ejecutar (1-13):";
		Leer seleccion;
		
		Segun seleccion Hacer
			1:
				Escribir "--- HOJA DE REGISTROS GENERALES ---";
				Para pos <- 0 Hasta total_registrados - 1 Con Paso 1 Hacer
					Escribir "Índice [", pos, "] -> Nombre: ", registro_aprendices[pos], " | Edad: ", edades_aprendices[pos], " años.";
				FinPara
				
			2:
				edad_maxima <- edades_aprendices[0];
				maxima_edad_conteo <- 0;
				
				Para pos <- 0 Hasta total_registrados - 1 Con Paso 1 Hacer
					Si edades_aprendices[pos] > edad_maxima Entonces
						edad_maxima <- edades_aprendices[pos];
					FinSi
				FinPara
				
				Escribir "La mayor edad registrada en la base de datos es: ", edad_maxima;
				Escribir "Alumnos que presentan dicha edad:";
				Para pos <- 0 Hasta total_registrados - 1 Con Paso 1 Hacer
					Si edades_aprendices[pos] = edad_maxima Entonces
						Escribir " * ", registro_aprendices[pos];
						maxima_edad_conteo <- maxima_edad_conteo + 1;
					FinSi
				FinPara
				Escribir "Total de alumnos con la edad máxima detectada: ", maxima_edad_conteo;
				
			3:
				Escribir "Escriba el nombre del nuevo aprendiz para la posición inicial:";
				Leer identidad_nueva;
				Escribir "Defina la edad de dicho estudiante:";
				Leer edad_nueva;
				
				Para pos <- total_registrados - 1 Hasta 0 Con Paso -1 Hacer
					registro_aprendices[pos + 1] <- registro_aprendices[pos];
					edades_aprendices[pos + 1] <- edades_aprendices[pos];
				FinPara
				
				registro_aprendices[0] <- identidad_nueva;
				edades_aprendices[0] <- edad_nueva;
				total_registrados <- total_registrados + 1;
				Escribir "Inserción exitosa en el índice 0 del sistema.";
				
			4:
				edad_exacta_18 <- 0;
				Para pos <- 0 Hasta total_registrados - 1 Con Paso 1 Hacer
					Si edades_aprendices[pos] = 18 Entonces
						edad_exacta_18 <- edad_exacta_18 + 1;
					FinSi
				FinPara
				Escribir "La cantidad de aprendices que cuentan con 18 años cumplidos es: ", edad_exacta_18;
				
			5:
				Escribir "Determine el nombre del aprendiz que irá al extremo final:";
				Leer registro_aprendices[total_registrados];
				Escribir "Determine la edad correspondiente:";
				Leer edades_aprendices[total_registrados];
				
				Escribir "Registro guardado en la última celda disponible (Índice ", total_registrados, ").";
				total_registrados <- total_registrados + 1;
				
			6:
				Escribir "Ingrese el nombre exacto de la persona que desea remover:";
				Leer estudiante_buscado;
				pos_baja <- -1;
				
				Para pos <- 0 Hasta total_registrados - 1 Con Paso 1 Hacer
					Si registro_aprendices[pos] = estudiante_buscado Entonces
						pos_baja <- pos;
					FinSi
				FinPara
				
				Si pos_baja > -1 Entonces
					Para j <- pos_baja Hasta total_registrados - 2 Con Paso 1 Hacer
						registro_aprendices[j] <- registro_aprendices[j+1];
						edades_aprendices[j] <- edades_aprendices[j+1];
					FinPara
					total_registrados <- total_registrados - 1;
					Escribir "El registro se eliminó satisfactoriamente del sistema.";
				SiNo
					Escribir "No se encontró coincidencia para remover el nombre especificado.";
				FinSi
				
			7:
				Escribir "Digite la identidad del aprendiz que desea rastrear:";
				Leer estudiante_buscado;
				se_encontro <- Falso;
				
				Para pos <- 0 Hasta total_registrados - 1 Con Paso 1 Hacer
					Si registro_aprendices[pos] = estudiante_buscado Entonces
						Escribir "Coincidencia hallada: ", estudiante_buscado, " habita en el índice de memoria: ", pos;
						se_encontro <- Verdadero;
					FinSi
				FinPara
				
				Si se_encontro = Falso Entonces
					Escribir "El nombre ingresado no se encuentra matriculado en la lista.";
				FinSi
				
			8:
				Escribir "--- LISTADO SEGMENTADO: PRIMEROS 10 REGISTROS ---";
				Para pos <- 0 Hasta 9 Con Paso 1 Hacer
					Si pos < total_registrados Entonces
						Escribir "Ubicación [", pos, "] -> ", registro_aprendices[pos], " - ", edades_aprendices[pos], " años.";
					FinSi
				FinPara
				
			9:
				Escribir "--- LISTADO SEGMENTADO: POSICIONES 11 A LA 20 (ÍNDICES 10 AL 19) ---";
				Para pos <- 10 Hasta 19 Con Paso 1 Hacer
					Si pos < total_registrados Entonces
						Escribir "Ubicación [", pos, "] -> ", registro_aprendices[pos], " - ", edades_aprendices[pos], " años.";
					FinSi
				FinPara
				
			10:
				Escribir "--- REGISTROS COMPRENDIDOS ENTRE LOS ÍNDICES LÓGICOS 10 Y 20 ---";
				Para pos <- 10 Hasta 20 Con Paso 1 Hacer
					Si pos < total_registrados Entonces
						
						Escribir "Índice [", pos, "] -> ", registro_aprendices[pos], " (", edades_aprendices[pos], " años).";
					FinSi
				FinPara
				
			11:
				Escribir "--- CONSULTA EXCLUSIVA DE ÍNDICES PARES DEL VECTOR ---";
				Para pos <- 0 Hasta total_registrados - 1 Con Paso 1 Hacer
					Si pos mod 2 = 0 Entonces
						Escribir "Posición Par [", pos, "] -> ", registro_aprendices[pos], " - ", edades_aprendices[pos], " años.";
					FinSi
				FinPara
				
			12:
				Escribir "--- AUDITORÍA ESTADÍSTICA GENERAL ---";
				suma_de_edades <- 0;
				joven_edad <- edades_aprendices[0];
				joven_nombre <- registro_aprendices[0];
				rango_jovenes <- 0;
				maxima_edad_conteo <- 0;
				
				Para pos <- 0 Hasta total_registrados - 1 Con Paso 1 Hacer
					suma_de_edades <- suma_de_edades + edades_aprendices[pos];
					
					Si edades_aprendices[pos] < joven_edad Entonces
						joven_edad <- edades_aprendices[pos];
						joven_nombre <- registro_aprendices[pos];
					FinSi
					
					Si edades_aprendices[pos] >= 18 Entonces
						maxima_edad_conteo <- maxima_edad_conteo + 1;
					FinSi
					
					Si edades_aprendices[pos] >= 18 Y edades_aprendices[pos] <= 25 Entonces
						rango_jovenes <- rango_jovenes + 1;
					FinSi
				FinPara
				
				promedio_de_edades <- suma_de_edades / total_registrados;
				
				Escribir "1. Media aritmética de edad del grupo: ", promedio_de_edades;
				Escribir "2. Integrante con menor edad detectado: ", joven_nombre, " (", joven_edad, " años).";
				Escribir "3. Volumen total de alumnos mayores de edad: ", maxima_edad_conteo;
				Escribir "4. Volumen de alumnos situados en rango de 18 a 25 años: ", rango_jovenes;
				
			13:
				Escribir "Cerrando sesión del sistema de control. Proceso concluido.";
				
			De Otro Modo:
				Escribir "La opción marcada no es válida en este menú. Intente otra vez.";
		FinSegun
		
	Hasta Que seleccion = 13
	
FinAlgoritmo