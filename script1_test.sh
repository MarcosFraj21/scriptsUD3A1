#!/bin/bash

# Nos pide un nombre de archivo o la ruta de un archivo y lo lee
read -p "Introduce el nombre del archivo o ruta del archivo: " archivo

# Verifica si el archivo existe
if [[ ! -e "$archivo" ]]; then
  echo "El archivo no existe."
  exit 1
fi

# Ejecuta ls -l para mostrar los permisos del archivo.
permisos=$(ls -l "$archivo")

echo "Permisos del archivo: $permisos"

# Corta la primera columna y extrae los permisos del usuario
permisos_usuario=$(echo "$permisos" | awk '{print $1}' | cut -c2-4)

# Función que interpreta los permisos del usuario
function verificar_permisos_usuario {
  permisos=$1
  permisos_usuario=""

  # Verificamos si tiene permisos de lectura (r), escritura (w) o ejecución (x)
  if [[ ${permisos:0:1} == "r" ]]; then
    permisos_usuario+="Lectura "
  fi
  if [[ ${permisos:1:1} == "w" ]]; then
    permisos_usuario+="Escritura "
  fi
  if [[ ${permisos:2:1} == "x" ]]; then
    permisos_usuario+="Ejecución "
  fi

  # Mostrar los permisos del usuario
  echo "Permisos del usuario: $permisos_usuario"
}

# Llamamos a la función de verificación de permisos del usuario
verificar_permisos_usuario "$permisos_usuario"
