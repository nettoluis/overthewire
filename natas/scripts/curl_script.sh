#!/bin/bash
level_number=$1
password=$2
header=$3
path=$4

url="http://natas${level_number}.natas.labs.overthewire.org/${path}"

if [ -z "$header" ]; then
    curl -u "natas${level_number}:${password}" "$url"
else
    curl -u "natas${level_number}:${password}" -H "$header" "$url"
fi

