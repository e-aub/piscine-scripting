#!/bin/bash
url="https://learn.zone01oujda.ma/assets/superhero/all.json"

curl $url | jq  '.[] | select(.id==1)' | grep -E 'name|power"'