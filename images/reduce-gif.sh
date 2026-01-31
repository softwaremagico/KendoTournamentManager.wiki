#!/bin/bash

for file in ./*.gif
do
	size1=`du -sh $file | cut -f1`
	gifsicle -O3 --no-conserve-memory --lossy=50 --colors 32 $file -o $file-comp
	mv $file-comp $file
	size2=`du -sh $file | cut -f1`
	echo "Compressed file ${file}: ${size1} to ${size2}"
done