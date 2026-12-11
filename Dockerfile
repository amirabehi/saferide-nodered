FROM nodered/node-red:latest

COPY settings.js /data/settings.js
# Optional: uncomment the next line if you add your exported flows.json to your Git repo
# COPY flows.json /data/flows.json

WORKDIR /data
RUN npm install --unsafe-perm --no-update-notifier --no-fund \
    @flowfuse/node-red-dashboard \
    node-red-node-email

WORKDIR /usr/src/node-red
EXPOSE 1880
