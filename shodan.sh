#! /bin/bash

# Shodan subdomain finder

echo "Shodan Subdomain finder"

echo "-----------------------"

echo "Enter Your Domain:"

read  domain

curl https://www.shodan.io/domain/$domain -O $domain

cat $domain | grep href | grep host | cut -d '>' -f 4 | sed 's/<\/a$//' > $domain-"ips"

cat $domain | grep  '<li>' | grep -v '<a'| cut -d '>' -f 2 | sed 's/<\/li$//' > $domain-"subdomains"
