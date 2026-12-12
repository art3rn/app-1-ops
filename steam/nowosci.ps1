#!/bin/bash
set -euo pipefail

appid=570
dane=$(curl --fail --silent --show-error --max-time 20 "https://api.steampowered.com/ISteamNews/GetNewsForApp/v2/?appid=$appid&count=1&maxlength=300&feeds=steam_community_announcements")
news=$(printf '%s' "$dane" | python3 -c 'import json, sys; news = json.load(sys.stdin)["appnews"]["newsitems"][0]; print("{} | {}".format(news["title"], news["url"]))')

echo "$news"
