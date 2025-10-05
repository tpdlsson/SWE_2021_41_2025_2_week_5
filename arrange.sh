#!/bin/bash

cd files

for file in *; do
    if [ -f "$file" ]; then
        first_char=$(echo "${file:0:1}" | tr '[:upper:]' '[:lower:]')
        mv "$file" "../$first_char/"
    fi
done

cd ..

