#!/bin/bash

find -type f -iregex ".*\.\(txt\)" | cut -d '.' -f2 | rev | cut -d '/' -f1 | rev