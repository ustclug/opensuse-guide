FROM docker.io/library/nginx:stable-alpine

COPY .docker/default.conf /etc/nginx/conf.d/default.conf
WORKDIR /var/www
COPY *.php *.css *.js *.ico *.gif *.pdf *.tar.gz ./
COPY archives/ archives/
COPY css/ css/
COPY images/ images/
COPY picdev/ picdev/
COPY picobs/ picobs/
COPY picsrv/ picsrv/
COPY video/ video/

# The legacy .php URLs serve static HTML. Never publish PHP source.
RUN grep -lF '<?' *.php; test $? -eq 1
