#!/bin/bash
set -euo pipefail

appid=$(python3 -c 'import json; gra = json.load(open("steam/gra.json", encoding="utf-8")); print(gra["appid"])')
dane=$(curl --fail --silent --show-error --max-time 20 "https://api.steampowered.com/ISteamUserStats/GetNumberOfCurrentPlayers/v1/?appid=$appid")
gracze=$(printf '%s' "$dane" | python3 -c 'import json, sys; print(json.load(sys.stdin)["response"]["player_count"])')

echo "Steam $appid | gracze teraz: $gracze"
