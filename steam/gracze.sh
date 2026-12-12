#!/bin/bash
set -euo pipefail

gra=$(cat steam/gra.json)
appid=$(printf '%s' "$gra" | python3 -c 'import json, sys; print(json.load(sys.stdin)["appid"])')
nazwa=$(printf '%s' "$gra" | python3 -c 'import json, sys; print(json.load(sys.stdin)["nazwa"])')

dane=$(curl --fail --silent --show-error --max-time 20 "https://api.steampowered.com/ISteamUserStats/GetNumberOfCurrentPlayers/v1/?appid=$appid")
gracze=$(printf '%s' "$dane" | python3 -c 'import json, sys; print(json.load(sys.stdin)["response"]["player_count"])')

echo "$nazwa | gracze teraz: $gracze"
