#!/bin/bash

#	Variables
dir_logs="/home/ed/ddaPM2/logs/"
arc_logs="${dir_logs}/despliegue.log"
#	Variables
repo_dest="/home/ed/app/"
url_repo="https://github.com/roxsross/devops-static-web.git"
rama_repo="ecommerce-ms"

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

clonado_repositorio(){
	log "INFO" "La carpeta destino ya existe, eliminandola para volver a generarla"
	rm -rf "$repo_dest"
	log "INFO" "Carpeta eliminada"  
	export GIT_TERMINAL_PROMPT=0
	log "INFO" "Clonando repositorio"
	git clone -q -b "$rama_repo" "$url_repo" "$repo_dest" &>/dev/null
	log "INFO" "Repositorio clonado"
	log "----" "Seteando los permisos sobre el destino del repositorio"
        chown -R ed:ed "$repo_dest"
        chmod -R 0755 "$repo_dest"
	log "INFO" "Listo, permisos como corresponde"
}
