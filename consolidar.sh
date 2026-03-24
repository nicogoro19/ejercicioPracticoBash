#!/bin/bash

    	for archivo in ~/EPNro1/entrada/*.txt
do
      	cat "$archivo" >> ~/EPNro1/salida/$FILENAME.txt
	mv "$archivo" ~/EPNro1/procesado/
done
