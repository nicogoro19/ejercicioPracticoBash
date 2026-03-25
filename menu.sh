#!/bin/bash
#integrantes del grupo: Victoria Iribarren,  Tiziano Diamanti, Nicolas Gorosito

export FILENAME="data"


#--------------------------------declara que si el archivo esta abierto con el formato -d, este borra todo el programa en background y elimina el entorno-------------------------------
if [ "$1" = "-d" ]; then
    if [ -f ~/EPNro1/proceso.pid ]; then
        kill $(cat ~/EPNro1/proceso.pid) 2>/dev/null
        echo "Proceso detenido"
    fi

    rm -rf ~/EPNro1
    echo "Entorno eliminado"
    exit 0
fi

#--------------------------------valida la variable filename que este declarada--------------------------------

if [ -z "$FILENAME" ]; then
    echo "Error: definí la variable de entorno FILENAME"
    exit 1
fi
opcion=0

while [ $opcion -ne 6 ];
do
echo

echo " --------------------MENU-------------------"
echo "1) CREAR ENTORNO"
echo "2) CORRER PROCESO"
echo "3) ORDENAR POR PADRON"
echo "4) ORDENAR DE MAYOR A MENOR LAS 10 NOTAS MAS ALTAS"
echo "5) BUSCAR EN EL PADRON "
echo "6) SALIR DEL MENU"
echo "seleccione una opcion del menu: "
read opcion

echo

case $opcion in 
1)clear
#----------------el -p sirve para crear directorios padres en caso de que no existan------------------
        mkdir -p ~/EPNro1/entrada
	mkdir -p ~/EPNro1/salida
	mkdir -p ~/EPNro1/procesado 
        echo "archivos creados !!"
        ;;

2)clear
#------------------------------corre los procesos ------------------------------
	bash "$HOME/EPNro1/consolidar.sh"  & 
	echo "se procesaron los datos"	
	;;
3)clear
#------------------------------------ordena por padron ------------------------------------
	sort -n ~/EPNro1/salida/$FILENAME.txt
	;;

4)clear
#------------------ordena de mayor a menor y con el | head agarra los primeros 10 ------------------------------------
	sort -k5 -nr ~/EPNro1/salida/$FILENAME.txt | head
	;;

5)clear
#------------------------------------busca el padron que necestiamos------------------
        echo "Ingrese padrón: "
        read padron
        grep "$padron" ~/EPNro1/salida/$FILENAME.txt
	;;

6)clear
#----------------------------------------------saliendo del menu----------------------------------------------
	echo "saliendo del menu"
	;;
	
*)clear
#------------------opcion no valida------------------
	echo "esta opcion no es valida"
	;;

esac
done
