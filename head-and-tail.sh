#!/bin/bash
# curl -s https://assets.01-edu.org/devops-branch/HeadTail.txt | tee >(tail -n 1) >(head -n 1) > /dev/null


# tmp=$(mktemp)
# curl -s https://assets.01-edu.org/devops-branch/HeadTail.txt > "$tmp";
# head -n 1 "$tmp";
# tail -n 1 "$tmp";

# rm "$tmp"

#!/bin/bash
curl -s https://learn.zone01oujda.ma/assets/devops-branch/HeadTail.txt | { head -n 1; tail -n 1; }
