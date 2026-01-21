#!/bin/bash
# This is launched by the cron job to go through each dispatch and update it.

SCRIPT_HOME="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
HANDBOOK_SCRIPT=${SCRIPT_HOME}/handbook_dispatches.sh

# Not Ready ## Has Macros #$HANDBOOK_SCRIPT cards_guild ; sleep 3
# Not Ready #$HANDBOOK_SCRIPT citizenship ; sleep 3
# Not Ready #$HANDBOOK_SCRIPT discord_server ; sleep 3
# Not Ready #$HANDBOOK_SCRIPT embassy_policy ; sleep 3
# Not Ready ## Has Macros #$HANDBOOK_SCRIPT executive_card_rewards ; sleep 3
$HANDBOOK_SCRIPT endorse_the_security_council ; sleep 3
# Not Ready #$HANDBOOK_SCRIPT executive_staff ; sleep 3
# Not Ready #$HANDBOOK_SCRIPT gameside_advocates ; sleep 3
# Not Ready #$HANDBOOK_SCRIPT mentoring_program ; sleep 3
# Not Ready #$HANDBOOK_SCRIPT recruitment_policy ; sleep 3
# Not Ready #$HANDBOOK_SCRIPT regional_assembly ; sleep 3
# Not Ready #$HANDBOOK_SCRIPT regional_forum ; sleep 3
# Not Ready #$HANDBOOK_SCRIPT rmb_guidelines ; sleep 3
# Not Ready #$HANDBOOK_SCRIPT roleplay ; sleep 3
# Not Ready #$HANDBOOK_SCRIPT the_north_pacific_army ; sleep 3
$HANDBOOK_SCRIPT the_north_pacific_handbook ; sleep 3
# Not Ready #$HANDBOOK_SCRIPT wa_voting_policy ; sleep 3
# Not Ready #$HANDBOOK_SCRIPT ways_to_get_involved ; sleep 3
# Not Ready #$HANDBOOK_SCRIPT why_you_should_be_in_tnp ; sleep 3
$HANDBOOK_SCRIPT keepers_of_the_north ; sleep 3
