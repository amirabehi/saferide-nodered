FROM nodered/node-red:latest

COPY settings.js /data/settings.js

EXPOSE 1880
