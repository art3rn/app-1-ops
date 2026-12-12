#!/bin/bash
set -euo pipefail

appid=570
dane=$(curl --fail --silent --show-error --max-time 20 "https://api.steampowered.com/ISteamUserStats/GetNumberOfCurrentPlayers/v1/?appid=$appid")
gracze=$(printf '%s' "$dane" | python3 -c 'import json, sys; print(json.load(sys.stdin)["response"]["player_count"])')

echo "Steam $appid | gracze teraz: $gracze"
