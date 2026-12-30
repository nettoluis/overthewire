#!/bin/bash
level_number=$1
password=$2
post_body=$3
path=$4

url="http://natas${level_number}.natas.labs.overthewire.org/${path}"

curl -u "natas${level_number}:${password}" \
    -X POST \
    -d "$3" \
    "$url"

curl -u natas8:ugXL95KQmUAJJj6bMezOlBNDyI9Imwkc \
  -X POST \
  -d "secret=oubWYf2kBq&submit=Submit" \
  http://natas8.natas.labs.overthewire.org/

