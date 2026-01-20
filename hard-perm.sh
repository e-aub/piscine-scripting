#!/bin/bash

#mkdir 0 3 A
#touch 1 2 4 5 6 7 8 9
cd hard-perm
chmod 401 0 A
chmod 402 1 9
chmod 604 2 8
chmod 777 3
chmod 510 4 7
chmod 460 5 6

# dr-------x 2 user user 4096 dec 13 17:50 0
# -r------w- 1 user user    0 dec 13 17:51 1
# -rw----r-- 1 user user    0 dec 13 17:51 2
# drwxrwxrwx 2 user user 4096 dec 13 17:51 3
# -r-x--x--- 1 user user    0 dec 13 17:51 4
# -r--rw---- 1 user user    0 dec 13 17:51 5
# -r--rw---- 1 user user    0 dec 13 17:51 6
# -r-x--x--- 1 user user    0 dec 13 17:51 7
# -rw----r-- 1 user user    0 dec 13 17:51 8
# -r------w- 1 user user    0 dec 13 17:51 9
# dr-------x 2 user user 4096 dec 13 17:50 A