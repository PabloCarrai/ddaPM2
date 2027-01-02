#!/bin/bash

#	Importando las funciones desde otro lado
. /home/ed/ddaPM2/scripts/funciones.sh



#	Necesito permisos sudo
if [[ "$EUID" -eq 0 ]]; then
  echo " Chequeando carpeta de logs"
  validar_carpeta_logs
  echo " Chequeando archivo de logs"
  validar_archivo_logs
  log "INFO" "Funciones de log aseguradas..."
  log "----" "------------------------------"
  log "INFO" "Clonando Repositorio"
  clonado_repositorio
else
  echo "Necesitas permisos sudo para poder hacer andar esto...."
  exit 1
fi
