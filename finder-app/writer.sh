#!/bin/bash

nameFile=$1
readstr=$2

if [ $# -ne 2 ]
then
  echo "Error: Faltan argumentos"
  exit 1
fi

mkdir -p "$(dirname "$nameFile")"

echo "$readstr" > "$nameFile"

if [ $? -ne 0 ]
then
    echo "Error: No se pudo crear o escribir en el archivo"
    exit 1
fi
