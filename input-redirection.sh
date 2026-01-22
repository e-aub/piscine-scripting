#!/bin/bash
cat  > show-info.sh << AUB
cat -e "The current directory is: $PWD"
"The default paths are:  $PATH"
"The current user is: $USERNAME"
AUB

chmod +x show-info.sh

