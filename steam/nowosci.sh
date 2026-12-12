#!/bin/bash
set -euo pipefail

appid=$(python3 -c 'import json; gra = json.load(open("steam/gra.json", encoding="utf-8")); print(gra["appid"])')
dane=$(curl --fail --silent --show-error --max-time 20 "https://api.steampowered.com/ISteamNews/GetNewsForApp/v2/?appid=$appid&count=1&maxlength=300&feeds=steam_community_announcements")
news=$(printf '%s' "$dane" | python3 -c 'import json, sys; news = json.load(sys.stdin)["appnews"]["newsitems"][0]; print("{} | {}".format(news["title"], news["url"]))')

echo "$news"
