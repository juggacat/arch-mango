#!/bin/bash

# Pittsburgh Coordinates
LAT="40.4406"
LON="-79.9959"

# Fetch data (Open-Meteo uses Celsius by default; we add &temperature_unit=fahrenheit for US units)
RESPONSE=$(curl -s "https://api.open-meteo.com/v1/forecast?latitude=${LAT}&longitude=${LON}&current=temperature_2m,weather_code&temperature_unit=fahrenheit")

if [ -z "$RESPONSE" ]; then
    echo "{\"text\": \"No Data\"}"
    exit 1
fi

TEMP=$(echo "$RESPONSE" | jq '.current.temperature_2m | round')
CODE=$(echo "$RESPONSE" | jq '.current.weather_code')

# Weather codes: 0=Clear, 1-3=Partly Cloudy, 45-48=Fog, etc.
case $CODE in
    0) ICON="☀️"; DESC="Clear";;
    1|2|3) ICON="⛅"; DESC="Partly Cloudy";;
    45|48) ICON="🌫️"; DESC="Fog";;
    51|53|55|61|63|65) ICON="🌧️"; DESC="Rain";;
    71|73|75) ICON="❄️"; DESC="Snow";;
    *) ICON="☁️"; DESC="Cloudy";;
esac

echo "{\"text\": \"${ICON} ${TEMP}°F\", \"tooltip\": \"${DESC}\"}"