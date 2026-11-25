#!/bin/bash

docker build . -t bios611

docker run -it \
-p 8787:8787 \
-v "${PWD}:/home/rstudio/work" \
bios611