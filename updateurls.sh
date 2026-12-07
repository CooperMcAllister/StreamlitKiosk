#!/bin/bash

curl -sL linktr.ee/team_fennec | grep -oP '(?<=")[^"]*streamlit[^"]*(?=")' | awk '!seen[$0]++' > /home/fennec/urls.txt

