#ls -l | sed -e "d" -e "n;d"
ls -l | sed -n -e "1d" -e "n;p;d"
