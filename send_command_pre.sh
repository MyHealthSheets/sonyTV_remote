#!/bin/sh
# Variables:
Media="AAAAAgAAAJcAAAA4Aw=="
Prev="AAAAAgAAAJcAAAA8Aw=="
Next="AAAAAgAAAJcAAAA9Aw=="
DPad="AAAAAgAAAJcAAABKAw=="
cUp="AAAAAgAAAJcAAABPAw=="
cDown="AAAAAgAAAJcAAABQAw=="
cL="AAAAAgAAAJcAAABNAw=="
cR="AAAAAgAAAJcAAABOAw=="
vUp="AAAAAQAAAAEAAAASAw=="
vDown="AAAAAQAAAAEAAAATAw=="
Mute="AAAAAQAAAAEAAAAUAw=="

myTV="192.168.22.30 3015"

set -e

echo "Input command from options:\n"
echo "Media, Prev, Next, DPad, cUp, cDown, cR, cL"
read input
#cmd="192.168.22.30 3015 $input"
#echo $cmd

if [ "$input" = "mute" ]; then
myCode="$Mute"
#echo "You enterend... $myTV $myCode"
exit 1
fi

#if [ "$1" = "192.168.22.30" ] || [ "$2" = "3015" ] || [ "$3" = "$input" ]; then
#  echo "Usage: $0 <TV_IP> <TV_PIN> <IRCC_COMMAND>"
#  exit 1
#fi

c="$myTV + $myCode"
echo "$c"
cmd="<?xml version=\"1.0\"?><s:Envelope xmlns:s=\"http://schemas.xmlsoap.org/soap/envelope/\" s:encodingStyle=\"http://schemas.xmlsoap.org/soap/encoding/\"><s:Body><u:X_SendIRCC xmlns:u=\"urn:schemas-sony-com:service:IRCC:1\"><IRCCCode>$c</IRCCCode></u:X_SendIRCC></s:Body></s:Envelope>"
echo $cmd
#cmd="<?xml version=\"1.0\"?><s:Envelope xmlns:s=\"http://schemas.xmlsoap.org/soap/envelope/\" s:encodingStyle=\"http://schemas.xmlsoap.org/soap/encoding/\"><s:Body><u:X_SendIRCC xmlns:u$
code=$(curl -w "%{http_code}" --silent -XPOST http://$1/sony/IRCC -d "$cmd" -H 'Content-Type: text/xml; charset=UTF-8' -H 'SOAPACTION: "urn:schemas-sony-com:service:IRCC:1#X_SendIRCC"' -H "X-Auth-PSK: $2" -o /dev/null )

if [ "$code" = "200" ]; then
  echo "✓"
else
  echo "Command failed (HTTP_CODE: $code, try running it in a console)"
  exit 1
fi
