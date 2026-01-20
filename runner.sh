if [ -z "$1" ]; then
    echo "Usage: $0 <script-to-run>"
    exit 1
fi

chmod +x $1
./$1