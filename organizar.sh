#!/bin/bash

mkdir -p organizacao
mkdir -p organizacao/textos
mkdir -p organizacao/imagens
mkdir -p organizacao/codigos
mkdir -p organizacao/outros

contador=0

nome_do_script=$(basename "$0") 

for file in *; do
    if [ -f "$file" ]; then
        
        if [[ "$file" == "$nome_do_script" ]]; then
            continue
        fi

        if [[ "$file" == *.txt ]] || [[ "$file" == *.pdf ]]; then
            mv "$file" organizacao/textos
            echo "Arquivo $file movido para textos"
        elif [[ "$file" == *.png ]] || [[ "$file" == *.jpg ]]; then
            mv "$file" organizacao/imagens
            echo "Arquivo $file movido para imagens"
        elif [[ "$file" == *.c ]] || [[ "$file" == *.sh ]] || [[ "$file" == *.java ]] || [[ "$file" == *.py ]] || [[ "$file" == *.cs ]]; then
            mv "$file" organizacao/codigos
            echo "Arquivo $file movido para codigos"
        else
            mv "$file" organizacao/outros
            echo "Arquivo $file não definido, movido para outros"
        fi
        
        ((contador++))
    fi
done

echo "Total de arquivos organizados: $contador"
