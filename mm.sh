#!/bin/bash

echo \ 
echo MAIMAKER3000

# get video description
link=$1
yt-dlp $link --write-description -o "playlist"
rm playlist.webm

# filter songs
grep -oE '^[0-9]{2}:[0-9]{2}[[:blank:]]([[:alpha:]]+[[:blank:]])+-([[:blank:]][[:alpha:]]+)+' playlist.description > list.txt
awk -f sub.awk list.txt > queries.txt
while read song; do
	yt-dlp "ytsearch:$song" -P ./playlist/ -o "$song" -t mp3 --write-thumbnail
done < queries.txt
