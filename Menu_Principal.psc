Proceso Menu_Principal
    Definir opcion Como Entero
    Definir enter Como Caracter
	
    Repetir
        Escribir "MENU PRINCIPAL"
        Escribir "1. Suma de edades y su promedio"
        Escribir "2. Determinar si un numero es par o impar"
        Escribir "3. Determinar si un numero es primo"
        Escribir "4. Identificar si un numero es nulo, positivo o negativo"
        Escribir "5. Salir"
        Escribir "SELECCIONE UNA OPCIÓN: "
        Leer opcion
		
		Segun opcion Hacer
			1:
				EdadPromedio
			2:
				NumeroParImpar
			3:
				NumeroPrimo
			4:
				PositivoNegativoNulo
			5:
				Escribir "Saliendo del sistema..."
			De Otro Modo:
				Escribir "Opcion no valida, intente de nuevo"
		FinSegun
		
        Si opcion <> 5 Entonces
            Escribir ""
            Escribir "Presione ENTER para continuar..."
            Leer enter
        FinSi
    Hasta Que opcion = 5
FinProceso

SubProceso EdadPromedio
	Definir C,S, ed Como Entero
    Definir Pr Como Real
	C<- 0
	S<- 0
    Repetir 
		Escribir "Ingrese las edades de la persona (Escribir -1 para terminar)"
		Leer ed
		Si ed > -1 Entonces
			C<-C + 1
			s<-S + ed
		Fin Si
	Hasta Que ed = -1
			Si C = 0 Entonces
			Escribir "No se ingresaron edades."
		SiNo
        Pr <- S / C
        Escribir "La suma total de estas ", C, " edades es: ", S
		Escribir "Y su promedio es: ", Pr
    FinSi
FinSubProceso

SubProceso NumeroParImpar
    Definir n Como Entero
    Escribir "Ingrese un numero: "
    Leer n
    Si n MOD 2 = 0 Entonces
        Escribir "El numero ",n," es PAR."
    SiNo
        Escribir "El numero ",n," es IMPAR."
    FinSi
FinSubProceso

SubProceso NumeroPrimo
    Definir n,i,contador Como Entero
    Escribir "Ingrese un numero: "
    Leer n
    Si n < 2 Entonces
        Escribir "Los numeros menores que 2 no son primos."
    SiNo
        contador <- 0
        Para i <- 1 Hasta n Con Paso 1 Hacer
            Si n MOD i = 0 Entonces
                contador <- contador + 1
            FinSi
        FinPara
        Si contador = 2 Entonces
            Escribir "El numero ",n," es PRIMO."
        SiNo
            Escribir "El numero ",n," NO es primo."
        FinSi
    FinSi
FinSubProceso

SubProceso PositivoNegativoNulo
    Definir n Como Entero
    Escribir "Ingrese un numero: "
    Leer n
    Si n = 0 Entonces
        Escribir "El numero es NULO (cero)."
    SiNo
        Si n > 0 Entonces
            Escribir "El numero ",n," es POSITIVO."
        SiNo
            Escribir "El numero ",n," es NEGATIVO."
        FinSi
    FinSi
FinSubProceso