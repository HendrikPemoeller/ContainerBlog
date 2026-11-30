# syntax=docker/dockerfile:1

# Gibt das Image an, in dem gebaut werden soll
FROM hugomods/hugo:nightly-non-root AS hugo

# Setzt das aktuelle Arbeitsverzeichnis, ähnlich wie (cd /tmp/hugo)
WORKDIR /tmp/hugo

# Kopiert sich das Git repository mit dem Source-Code des Blogs
RUN git clone https://github.com/HendrikPemoeller/ContainerBlog.git

# Wechselt das Arbeitsverzeichnis
WORKDIR /tmp/hugo/ContainerBlog/themes/

# Kopiert sich das Theme des Blogs
RUN git clone https://github.com/panr/hugo-theme-terminal.git terminal

# Wechselt das Arbeitsverzeichnis
WORKDIR /tmp/hugo/ContainerBlog/

# Definiert ein Argument, dass im Build überschrieben werden kann.
ARG HUGO_ARGS=""

# Generiert den HTML, CSS, etc. des Blogs 
RUN hugo build . ${HUGO_ARGS}

# Wechselt in den nginx Container (Webserver)
FROM nginx

# Kopiert aus dem hugo container in dem wir gebaut haben das Blog in das Webserver Verzeichnis
COPY --from=hugo /tmp/hugo/ContainerBlog/public/ /usr/share/nginx/html
