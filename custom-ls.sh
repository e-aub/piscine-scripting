#!/bin/bash
alias custom-ls='ls -la --sort=size --time-style=long-iso | awk '\''{print $5, $1, $3, $6, $7, $8, $9}'\'''
