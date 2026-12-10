FROM rocker/verse
RUN R -e "install.packages('tidyverse')"
RUN R -e "install.packages('zoo')"
RUN R -e "install.packages('stringr')"
RUN R -e "install.packages('imager')"
#RUN R -e "install.packages('')"