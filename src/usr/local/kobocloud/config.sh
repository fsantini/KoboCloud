#!/bin/bash

KC_HOME=$(dirname $0)
ConfigFile=$KC_HOME/kobocloudrc.tmpl

if uname -a | grep -q 'x86\|Darwin'
then
    . $KC_HOME/config_pc.sh
else
    . $KC_HOME/config_kobo.sh
fi

# created by a service script when a remote folder cannot be listed
SyncErrorFlag="$Logs/syncError.flag"
