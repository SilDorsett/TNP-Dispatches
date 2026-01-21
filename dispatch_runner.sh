#!/bin/bash

#set -x

export LC_ALL=en_US.UTF-8
export LANG=en_US.UTF-8
export LANGUAGE=en_US.UTF-8

issuing_nation="$1"
dispatch_command="$2"

if [ "$dispatch_command" == "edit" ]; then
   dispatch_id="$3"
   dispatch_category="$4"
   dispatch_subcategory="$5"
   dispatch_title="$6"
   dispatch_content="$7"
elif [ "$dispatch_command" == "new" ]; then
   dispatch_category="$3"
   dispatch_subcategory="$4"
   dispatch_title="$5"
   dispatch_content="$6"
else
   echo "Error: Invalid command given. Must be \"new\" or \"edit\"."
   exit 1
fi

SCRIPT_HOME="$(cd -- "$MY_PATH" && pwd)"
DATA_HOME=${HOME}/.data/dpsystem

TODAY=$(date +%Y%m%d)
# NationStates Login Credentials

x_autologin=$(cat ${DATA_HOME}/${issuing_nation}.cred.dat)

if [ -z $x_autologin ]; then
   echo "Error: No credentials file ${issuing_nation}.cred.dat found."
   exit 1
fi

user_agent=$(cat ${DATA_HOME}/useragent.dat)

url="https://www.nationstates.net/cgi-bin/api.cgi"
#dispatch_content=$(echo -n "$dispatch_content" | jq -s -R -r @uri)
#dispatch_title=$(echo -n "$dispatch_title" | jq -s -R -r @uri)

curl_data="nation=${issuing_nation}"
curl_data="${curl_data}&c=dispatch"
curl_data="${curl_data}&dispatch=$dispatch_command"
if [ "$dispatch_command" == "edit" ];then
   curl_data="${curl_data}&dispatchid=$dispatch_id"
fi
curl_data="${curl_data}&title=$dispatch_title"
curl_data="${curl_data}&text=$dispatch_content"
curl_data="${curl_data}&category=$dispatch_category"
curl_data="${curl_data}&subcategory=$dispatch_subcategory"

curl_prepare="${curl_data}&mode=prepare"

response_prepare=$(curl -i -H "Content-Type: application/x-www-form-urlencoded; charset=UTF-8" \
                        -H "X-Autologin: $x_autologin" -A "$user_agent" \
                        "$url" --data "$curl_prepare" --http1.1)

echo "$response_prepare"

token=$(echo $response_prepare | grep -o '<SUCCESS>.*</SUCCESS>' | sed -e 's/<SUCCESS>//;s/<\/SUCCESS>//')
x_pin=$(echo "$response_prepare" | awk 'BEGIN {IGNORECASE=1} /^X-pin:/ {print $2}')

echo "token: $token"
echo "x-pin: $x_pin"

if [ -z $token ]; then
	echo "[ERROR] Token not received." ; exit 1
else
	sleep 2
	curl_execute="${curl_data}&mode=execute&token=$token"
	response_execute=$(curl -H "X-Pin: $x_pin" -A "$user_agent" "$url" --data "$curl_execute" --http1.1)
	echo "$response_execute"
fi
