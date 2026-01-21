#!/bin/bash

set -x

export LC_ALL=en_US.UTF-8
export LANG=en_US.UTF-8
export LANGUAGE=en_US.UTF-8

issuing_nation="$1"
dispatch_command="$2"

if [ "$dispatch_command" == "edit" ]; then
   dispatch_id="$3"
   dispatch_category="$4"
   dispatch_subcategory="$5"
   dispatch_title="$(cat $6)"
   dispatch_content="$(cat $7)"
elif [ "$dispatch_command" == "new" ]; then
   dispatch_category="$3"
   dispatch_subcategory="$4"
   dispatch_title="$(cat $5)"
   dispatch_content="$(cat $6)"
else
   echo "Error: Invalid command given. Must be \"new\" or \"edit\"."
   exit 1
fi

SCRIPT_HOME="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
DATA_HOME=${HOME}/.data/dpsystem

dispatch_content=$(python3 -c "import html, sys; print(html.escape(sys.stdin.read()).encode('ascii', 'xmlcharrefreplace').decode())" <<< "$dispatch_content")
dispatch_title=$(python3 -c "import html, sys; print(html.escape(sys.stdin.read()).encode('ascii', 'xmlcharrefreplace').decode())" <<< "$dispatch_title")

dispatch_content=$(echo -n "$dispatch_content" | jq -s -R -r @uri)
dispatch_title=$(echo -n "$dispatch_title" | jq -s -R -r @uri)

if [ "$dispatch_command" == "edit" ]; then
   ${SCRIPT_HOME}/dispatch_runner.sh "$issuing_nation" "$dispatch_command" "$dispatch_id" "$dispatch_category" "$dispatch_subcategory" "$dispatch_title" "$dispatch_content"
elif [ "$dispatch_command" == "new" ]; then
   ${SCRIPT_HOME}/dispatch_runner.sh "$issuing_nation" "$dispatch_command" "$dispatch_category" "$dispatch_subcategory" "$dispatch_title" "$dispatch_content"
fi
