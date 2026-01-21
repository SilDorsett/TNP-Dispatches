#!/bin/bash
#set -x

TODAY=$(date +%Y%m%d)
NS_HOME=/mnt/nationstates

dispatch_name=$1
dispatch_nation=the_northern_light

if [ -z $dispatch_name ]; then
	echo "Usage: ./handbook_dispatches.sh \$dispatch_name"
	echo "Available Dispatches: cards_guild citizenship discord_server embassy_policy executive_card_rewards executive_staff gameside_advocates mentoring_program recruitment_policy regional_assembly regional_forum rmb_guidelines roleplay the_north_pacific_army  the_north_pacific_handbook wa_voting_policy ways_to_get_involved why_you_should_be_in_tnp" 
	exit 1
fi

dispatch_row_number="$(cat /home/nationstates/dispatches/dat/$dispatch_name | egrep "^row=" | cut -d'=' -f2)"
dispatch_sheet_name="$(cat /home/nationstates/dispatches/dat/$dispatch_name | egrep "^sheet=" | cut -d'=' -f2)"

SPREADSHEET_ID="$(cat /home/nationstates/dispatches/dat/$dispatch_name | egrep "^id=" | cut -d'=' -f2)"
RANGE_NAME="${dispatch_sheet_name}!A${dispatch_row_number}:D${dispatch_row_number}"
JSON_KEY_FILE="/home/nationstates/data/tnpstatistics-0bad485533ef.json"

prep_script=/home/nationstates/dispatches/dispatch_prep.sh
runner_script=/home/nationstates/dispatches/dispatch_runner.sh

dispatch_maintainer_data=$(python /home/nationstates/dispatches/read_dispatch_row.py "$SPREADSHEET_ID" "$RANGE_NAME" "$JSON_KEY_FILE")

IFS=$'\t' read -r dispatch_id dispatch_title dispatch_subcategory dispatch_body <<< "$dispatch_maintainer_data"

dispatch_body="${dispatch_body//\\n/$'\n'}"

echo "Column A: $dispatch_id"
echo "Column B: $dispatch_title"
echo "Column C: $dispatch_subcategory"
echo "Column D: $dispatch_body"

temp_title="/tmp/$(date +%s)_dispatch_title.tmp"
temp_body="/tmp/$(date +%s)_dispatch_body.tmp"

echo "$dispatch_title" > $temp_title
echo "$dispatch_body" > $temp_body

dispatch_category="${dispatch_subcategory:0:1}"

##MACROS
## This section will replace anything with a @@SPECIAL_VALUE@@ that can't be stored in another spreadsheet with the correct values.
##

case $dispatch_name in
	cards_guild ) 
		echo "Has Macros" ; exit 1
		;;
	citizenship );;
	discord_server );;
	embassy_policy );;
	executive_card_rewards )
	       	echo "Has Macros" ; exit 1
		;;
	executive_staff );;
	gameside_advocates );;
	mentoring_program );;
	recruitment_policy );;
	regional_assembly );;
	regional_forum );;
	rmb_guidelines );;
	roleplay );;
	the_north_pacific_army );;
	the_north_pacific_handbook );;
	wa_voting_policy );;
	ways_to_get_involved );;
	why_you_should_be_in_tnp );;
	endorse_the_security_council )
                SC_FILE=$NS_HOME/securitycouncil/securitycouncil.${TODAY}.txt
                SC_ROWS=$(
                  sed 's/.*/[tr][td][nation]&[\/nation][\/td][\/tr]/' "$SC_FILE" | paste -sd '' -
                )
                sed -i "s|@@SECURITY_COUNCIL@@|$SC_ROWS|g" "$temp_body"
                ;;
	keepers_of_the_north )
		KEEPERS_FILE=$NS_HOME/keepers/keepers_of_the_north.${TODAY}.txt
                KEEPERS_ROWS=$(
                #  sed 's/.*/[nation]&[\/nation]/' "$KEEPERS_FILE" | paste -sd '' -
                  sed 's/.*/[nation]&[\/nation], /' "$KEEPERS_FILE" | paste -sd '' -
                )
                sed -i "s|@@KEEPERS_OF_THE_NORTH@@|$KEEPERS_ROWS|g" "$temp_body"
                ;;
esac

$prep_script $dispatch_nation edit $dispatch_id $dispatch_category $dispatch_subcategory $temp_title $temp_body

#rm $temp_title
#rm $temp_body

