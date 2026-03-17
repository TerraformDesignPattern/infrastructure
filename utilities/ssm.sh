#!/bin/bash

help_message() {
  echo -e "Usage: $0 [put||]\n"
  echo -e "The following arguments are supported:"
  echo -e "\tget        \t Get value for SSM parameter "
  echo -e "\tput        \t Update value of SSM parameter "
}

get() {
  read -p 'SSM Key (ie /opt/ssm-param): ' SSM_PARAM_KEY
  aws ssm get-parameter --name $SSM_PARAM_KEY
  #--with-decryption
}


put() {
  read -p 'SSM Key (ie /opt/ssm-param): ' SSM_PARAM_KEY
  read -p 'SSM Value: ' SSM_PARAM_VALUE
  aws ssm put-parameter --name $SSM_PARAM_KEY --value $SSM_PARAM_VALUE --overwrite
}


if [ "$1" = "-h" ] || [ "$1" = "--help" ]; then
  help_message
fi

ACTION="$1"

case $ACTION in
  get|put)
    $ACTION $@
    ;;
  ****)
    echo "That is not a valid choice."
    help_message
    ;;
esac
