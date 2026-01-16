FROM rocker/r-ver:4.3.1
WORKDIR /app
COPY . .
RUN Rscript requirements.R
EXPOSE 8000
CMD ["Rscript", "plumber.R"]
