#ls -l | sed -e "d" -e "n;d"
ls -l | sed -n -e "n;p;d"
