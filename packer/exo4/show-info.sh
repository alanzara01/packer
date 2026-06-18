#!/bin/sh
echo "=== Informations systeme ==="
cat /system-info.txt
echo ""
echo "=== OS ==="
cat /etc/os-release
echo ""
echo "=== Outils disponibles ==="
which curl && echo "curl : OK"
which wget && echo "wget : OK"