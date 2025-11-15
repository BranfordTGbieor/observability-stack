FROM alpine:latest

RUN apk add --no-cache curl bash

WORKDIR /app

COPY push_metrics.sh /app/push_metrics.sh

# Run the script every 30 seconds to simulate a cron job
CMD while true; do \
    /app/push_metrics.sh; \
    sleep 30; \
done

