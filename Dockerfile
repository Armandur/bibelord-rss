FROM python:3.12-slim

LABEL se.svky.mal.id="bibelord-rss" \
      se.svky.mal.namn="Dagens bibelord" \
      se.svky.mal.vard="bibelord-rss" \
      se.svky.mal.port="8080" \
      se.svky.mal.halsovag="/healthz" \
      se.svky.mal.publika_vagar='{"/":"/widget", \
        "/rss.xml":"/rss.xml", \
        "/widget/revision":"/widget/revision", \
        "/widget-assets/widget.css":"/widget-assets/widget.css", \
        "/widget-assets/widget.js":"/widget-assets/widget.js", \
        "/widget-assets/screen-refresh.js":"/widget-assets/screen-refresh.js", \
        "/widget-assets/Spectral-Regular.ttf":"/widget-assets/Spectral-Regular.ttf", \
        "/widget-assets/Spectral-Italic.ttf":"/widget-assets/Spectral-Italic.ttf", \
        "/widget-assets/dmsans-latin.woff2":"/widget-assets/dmsans-latin.woff2", \
        "/widget-assets/OFL-DMSans.txt":"/widget-assets/OFL-DMSans.txt", \
        "/widget-assets/OFL.txt":"/widget-assets/OFL.txt"}' \
      se.svky.mal.cors='["/widget/revision", \
        "/widget-assets/Spectral-Regular.ttf", \
        "/widget-assets/Spectral-Italic.ttf", \
        "/widget-assets/dmsans-latin.woff2"]'

WORKDIR /app
COPY feed.py /app/
COPY widget /app/widget/
RUN mkdir -p /data && chown 10001:10001 /data

USER 10001:10001
CMD ["python", "-u", "/app/feed.py"]
