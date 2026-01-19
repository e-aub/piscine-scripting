#!/bin/bash
ls | tee >(head -1)  >(tail -1) > /dev/null