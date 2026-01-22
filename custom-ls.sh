#!/bin/bash
mkdir -p custom-ls/folder1
alias custom-ls='ls -l -g -a -s --sort=size "$@"'

