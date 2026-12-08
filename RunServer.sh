#!/bin/bash
opwd=$PWD
cd ..
pkill caddy
caddy run > /dev/null &
p1=$!
ghp --port 8000 > /dev/null & 
p2=$!
sleep 10
read -p "Press any key to stop the servers..." -n 1 -s
kill $p1
kill $p2
cd $opwd