#!/bin/bash
alias custom-ls='ls -la -s --sort=size "$@" | awk "{print \$1, \$2, \$3, \$4, \$6, \$7, \$8, \$9, \$10}"'
