#!/bin/bash

#	Variables
dir_logs="/home/ed/ddaPM2/logs/"
arc_logs="${dir_logs}/despliegue.log"

validar_carpeta_logs(){
	if [ -d "$dir_logs" ]; then
	  echo "no hago nada"  
	else
	  mkdir -p "$dir_logs"
	  chown ed:ed "$dir_logs"
	  chmod 0755 "$dir_logs"
	fi
}

validar_archivo_logs(){
	if [ -f "$arc_logs" ]; then
	  echo "El archivo existe"
	else
	  echo "Creando el archivo de logs..."
	  touch "$arc_logs"
	  chown ed:ed "$arc_logs"
	  chmod 0664 "$arc_logs"
	fi
}

log() {
    local NIVEL="$1"
    local MENSAJE="$2"
    local FECHA
    FECHA=$(date "+%Y-%m-%d %H:%M:%S")
    echo "[$FECHA] [$NIVEL] $MENSAJE" >> "$arc_logs"
    echo "$MENSAJE"
}

