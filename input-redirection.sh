#!/bin/bash
cat  > show-info.sh << 'AUB'
cat -e <<IN
The current directory is: $PWD
The default paths are: $PATH
The current user is: $USERNAME
IN
AUB

chmod +x show-info.sh

