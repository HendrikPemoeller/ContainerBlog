+++
title = "Eigenes Image erstellen"
date = "2026-11-19T08:51:17+01:00"
draft = false
+++

# Eigenes Image erstellen

In diesem Teil wollen wir unser erstes Image erstellen. Als Beispiel dient uns das Block, in dem dieser Kurs zu finden ist. Dieses muss als erstes gebaut werden und dann in einen Container verpackt werden, der einen Webserver beinhaltet.

## Über das Blog

Das Blog läuft auf einem Hugo Content Management System, das aus Markdown-Dateien eine statische Webseite macht. Hugo baut sehr schnell und ermöglicht daher flottes arbeiten in den Labs. 

## Dockerfile

Ein Dockerfile ist eine Datei mit Anweisungen, wie ein Image zu bauen ist. Häufig baut man zwei Images. Das erste ist ein Build-Image, in dem, wie in unserem Fall, aus dem Hugo-Code, HTML- und CSS-Code gebaut wird. Das hat den Vorteil, dass nichts was nur zum bauen und testen benötigt wird, später in dem Container vorhaneden ist, in dem er läuft. Wenn also zum testen z.b.: CurlLib genutzt wird ist diese später nicht zur Laufzeit, des deployten Containers Vorhanden.


``` bash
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

#Definiert ein Argument, dass im Build überschrieben werden kann.
ARG HUGO_ARGS=""

# Generiert den HTML, CSS, etc. des Blogs 
RUN hugo build . ${HUGO_ARGS}

# Wechselt in den nginx Container (Webserver)
FROM nginx

# Kopiert aus dem hugo container in dem wir gebaut haben das Blog in das Webserver Verzeichnis
COPY --from=hugo /tmp/hugo/ContainerBlog/public/ /usr/share/nginx/html

```

## Docker/Podman Build / Run 

Bauen kann man das Containter-Image mit dem Build-Befehl, dieses führt die Schritte des Dockerfiles aus und stellt das Dockerfile in der localen Registry zur Verfügung. 

```bash 
podman build . -t blog
```

{{% details summary="Output" %}}

``` bash
podman build . -t blog
[1/2] STEP 1/7: FROM hugomods/hugo:nightly-non-root AS hugo
[1/2] STEP 2/7: WORKDIR /tmp/hugo
--> Using cache c66961379898ed975609da61ba8f0c0c7390d43aa3be197b4d0e7667a1d19321
--> c66961379898
[1/2] STEP 3/7: RUN git clone https://github.com/HendrikPemoeller/ContainerBlog.git
--> Using cache 89ea195dd3849f24fada501306960a542301a3ca3dbcaa62888939cd7e8cf65a
--> 89ea195dd384
[1/2] STEP 4/7: WORKDIR /tmp/hugo/ContainerBlog/themes/
--> Using cache a7f4e3c02191c3214936341d128908cd325f606de25aab16d4e3df3f78242e21
--> a7f4e3c02191
[1/2] STEP 5/7: RUN git clone https://github.com/panr/hugo-theme-terminal.git terminal
--> Using cache 9964ad723c2ef7fcc26b35c6032c395a81ce2b4fe59187dfbf5d5e247a200284
--> 9964ad723c2e
[1/2] STEP 6/7: WORKDIR /tmp/hugo/ContainerBlog/
--> Using cache 394d90e9b11daacd82cc4947e1c67bb82bb3edec463c3f90037a1912b605ab91
--> 394d90e9b11d
[1/2] STEP 7/7: RUN hugo build
--> Using cache efc3b36fa79d0c52aad03465f276d6c92bedb06f2c98ff76f736c5d7ae4c5b3f
--> efc3b36fa79d
[2/2] STEP 1/2: FROM nginx
Resolved "nginx" as an alias (/etc/containers/registries.conf.d/000-shortnames.conf)
Trying to pull docker.io/library/nginx:latest...
Getting image source signatures
Copying blob sha256:fe7e9c25fd18a3034fb1c7062cf230d88513fec36d4c6a7af195822c8e0831dd
Copying blob sha256:e9e9e661183b49a02f4cb6869e1cb20bad78e24e2a1638dbc62dc8a821880e68
Copying blob sha256:48fb00926fe468d83ca04ee6775f36350d17e0f328dfcb03aadb5de0c52ae3f6
Copying blob sha256:fac7e31e2c81bddc5de0eb648fb5d8f762a1541b3c9d624dd803a72699f63ac7
Copying blob sha256:7bc3c072f7b6d7887f9c791a426cbb618244454d9c8bd03b081beae04fad646a
Copying blob sha256:e8ffb119deacc8c7a3bf268f832d79acb8dfc2bb4ae4f8d8243d82f7141975bd
Copying blob sha256:48457119d4a609df81076b8526f32ad6112753adfe51fda11deef844cb559a90
Copying config sha256:c155a6bebc3cde493e21033f14c3fc731c2ca46ba162568c3458871c8af9c318
Writing manifest to image destination
[2/2] STEP 2/2: COPY --from=hugo /tmp/hugo/ContainerBlog/public/ /usr/share/nginx/html
[2/2] COMMIT blog
--> 1358ef819392
Successfully tagged localhost/blog:latest
1358ef81939227dd34c83917cef725ef97d8c0f68644b7077eb3a4ec49e7d572
```

{{% /details %}}

