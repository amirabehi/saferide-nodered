FROM nodered/node-red:latest

COPY settings.js /data/settings.js

EXPOSE 1880

WORKDIR /data
RUN npm install --unsafe-perm --no-update-notifier --no-fund \
    @flowfuse/node-red-dashboard \
    node-red-node-email
