#!/bin/bash
# This script performs a basic security assessment on websites.
# Creator: Taft Dempsey
# IS310 Bash Project
# Pseudocode:
# 1: Create a CLI where the user can input a website and have the option to do an Nmap scan.
# 2: Create a rport .txt file for the report.
# 3: Find DNS information using Dig.
# 4: Find HTTP information using Curl.
# 5: Find sub domains using Subfinder.
# 6: FInd open ports and service information using Nmap.
# 7: Create a report file with all the information found.
 
#Checks for the domain in the CLI.
if [ -z "$1" ]; then
	echo "Usage: $0 example.com [--authorized-nmap]"
	exit 1
fi

DOMAIN="$1"

#Does not accept urls.
if [[ ! "$DOMAIN" =~ ^[a-zA-Z0-9][a-zA-Z0-9.-]*[a-zA-Z0-9]$ ]] ||
   [[ "$DOMAIN" == *..* ]]; then
    echo "Invalid domain."
    exit 1
fi

# Checks if domain exists.
if [[ -z "$(dig +short "$DOMAIN" A)" ]]; then
	echo "Error: $DOMAIN not found."
	exit 1
fi

echo "$DOMAIN found!"
#Creating the report document.
REPORT="report_${DOMAIN}.txt"

echo "Basic Website Security Asessment" >> "$REPORT"
echo "Target: $DOMAIN" >> "$REPORT"
echo "Assessment Date: $(date)" >> "$REPORT"

echo "" >> "$REPORT"


#DNS Information
echo "--------DNS Information---------" >> "$REPORT"

dns_information=$(
    for record in A AAAA MX NS TXT; do
        dig +noall +answer "$DOMAIN" "$record"
    done
)
echo -e "DNS scan finding IPv4, IPv6, mail servers, name servers, and TXT records:\n $dns_information" >> "$REPORT"

# HTTP Information
echo "" >> "$REPORT"
echo "--------HTTP Headers------------" >> "$REPORT"
curl_information=$(curl -I --max-time 15 "https://$DOMAIN" 2>&1)
echo -e "Header finidngs from a curl command:\n $curl_information" >> "$REPORT"

# Subdomain Report
echo "" >> "$REPORT"
echo "-------Subdomains---------------" >> "$REPORT"
sub_information=$(subfinder -d "$DOMAIN" -silent 2>&1)
echo -e "Subdomain search results:\n $sub_information" >> "$REPORT"

# Nmap and Port Scanning
echo "" >> "$REPORT"
echo "-------Port Scan Information------" >> "$REPORT"

if [ "${2:-}" = "--authorized-nmap" ]; then
	nmap_information=$(nmap -sT -Pn -T2 --host-timeout 60s "$DOMAIN") 
	echo "Nmap Report: $nmap_information" >> "$REPORT"
else
	echo "Nmap scan skipped for this test." >> "$REPORT"
fi

echo "" >> "$REPORT"
echo "BASIC ASSESSMENT COMPLETE!" >> "$REPORT"

echo "Basic assessment complete on $DOMAIN"
echo "The report has been seen to $REPORT"
