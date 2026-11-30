+++
title = 'Kubernetes, OpenShift, Cluster usw.'
date = "2026-11-30T11:51:17+01:00"
draft = false
+++


# Kubernetes, OpenShift, Cluster usw.

Danach wir jetzt einen Blick auf die Docker Grunlagen geworfen haben geht, es jetzt um Kubernetes, Openshift und wie das alles mit einander zusammen hängt.

## Kubernetes

Und wer hat´s erfunden? Google! Google hat es als 2014 erfunden um Dienste wie die Suche oder GMail zu betreiben. Es war also von Anfang an drauf ausgelegt, große verteilte Anwendungen zu betreiben. 2015 schenke Google Kubernetes der Cloud Native Computing Fondation CNCF, einer Unterorganisation der Linux Foundation. 

### Funktionsweise

Das Grundprinzip von Kubernetes ist, dass der Zustand der betriebenen Anwendungen und des Clusters in songenannten YAML Dateien zu beschreiben. Kubernetes überwacht dann diesen Zustand und wenn er vom Soll abweicht, versucht Kubernetes das Soll wieder herzustellen. 

Im falle eines einfachen NGINX Deployments würde das so aussehen:

``` YAML
apiVersion: apps/v1
kind: Deployment
metadata:
  name: nginx-deployment
  labels:
    app: nginx
spec:
  replicas: 3
  selector:
    matchLabels:
      app: nginx
  template:
    metadata:
      labels:
        app: nginx
    spec:
      containers:
      - name: nginx
        image: nginx:1.14.2
        ports:
        - containerPort: 80
```

Das Attribut `replicas: 3` sagt uns, das 3 Pods hochgefahren werden sollen. `Pods` sind im Prinzip laufende Container im Server. Die Container sollen vom image ein `nginx:1.14.2` sein und den Port 80 freigeben. ruft man jetzt:

``` bash
kubectl apply -f <deploymentfile>
```

Wird im Cluster eine resource vom typ Deployment erstellt und der Cluster merkt, das das Soll (replicas: 3) nicht erfüllt ist, dann versucht er diesen Zustand herzustellen, sollang es ihm resourcentechnisch möglich ist. Er startet also 3 Pods/Instanzen vom NGINX.

Sollte jetzt eine Pod aus irgend einen Grun sterben, bemert Kubernetes dies und versucht den Erwünschten Zustand wieder herzustellen. 


## Openshift 

Open Shift setzt auf Kubernetes auf. Es ist ein opinonated Enterprise Distribution von RedHat, bei der im Default schon sehr viele entscheidungen getroffen worden sind, z.b.: Welche Container- und Netzwerk-Engine verwendet wird, wielviel erlaubt ist, mit welchem Tool man sich an ein AD hängt, etc. Gemini hat dazu mal eine schöne Übersicht gemacht: 

| Merkmal | Kubernetes (Vanilla) | Red Hat OpenShift |
| :--- | :--- | :--- |
| **Charakter** | Open-Source-Projekt / Framework | Enterprise-Plattform (PaaS / CaaS) |
| **Installation** | Komplex; viele Einzelkomponenten müssen selbst gewählt und integriert werden. | Automatisiert und standardisiert („Batteries included“). |
| **Sicherheit** | Standardmäßig recht offen; muss manuell gehärtet werden (z. B. RBAC, Netzwerkrichtlinien). | „Security by Default“: Sehr strikte Sicherheitsvorgaben (z. B. laufen Container standardmäßig nicht als `root`). |
| **Benutzeroberfläche** | Rudimentäres Web-Dashboard. | Umfangreiche Web-Konsole für Entwickler und Administratoren. |
| **CI/CD & Dev-Tools** | Nicht enthalten (muss über Drittanbieter wie Jenkins, ArgoCD etc. ergänzt werden). | Integriert (z. B. OpenShift Pipelines auf Basis von Tekton, OpenShift GitOps, Source-to-Image). |
| **Networking (Ingress)** | Benötigt einen separaten Ingress-Controller (z. B. NGINX). | Bringt ein eigenes Routing-Konzept (*Routes*) und einen integrierten Load-Balancer mit. |
| **Container Registry** | Nicht enthalten (externe Registry wie Docker Hub nötig). | Integrierte private Container-Registry. |
| **Support** | Community-Support (oder über Cloud-Anbieter wie AWS EKS, Google GKE). | Professioneller 24/7-Enterprise-Support durch Red Hat / IBM. |

Sie ermöglicht einen Schnelleren Einstieg mit Support von RedHat oder auch anderen Dienstleistern. Kubernetes in seiner Reihnform, wird selten Betrieben und On-Premise ist OpenShift der Marktführer. Heufig wird Kubernetes gemanaged bei HyperScalern wie AWS, Azure oder der Gooogle Cloud angeboten. 

### Häufige Komponenten eines Kubernetes Clusters. 

Ein paar Komponenten werden hier beschrieben, diese Aufzählung hat keinen Anspruch auf vollständigkeit:  

| Komponente | Beschreibung | Beispielapplication |
| :--- | :--- | :--- |
| Container Engine | Kümmert sich ausführung der Container und der Isolierung des Containers vom Host System. | Containerd |
| Container Registry | Centraler Ort an dem Container Images verwalter werden. Sie managed den Zugriff und macht Security scans | Harbor |
| GitOps | Beim GitOps ansatz geht es darum, das es immer ein stand an YAML Dateien im Git gibt, die den Cluster Zustand beschreibt. Dies Ermöglicht es nachzuvollziehen wann, wer, welche Änderungen an der Konfiguration durchgeführt hat.| ArgoCD |
| Secret Manager | Anwendungen benötigen Geheimnisse, bekannte Vertreter sind da z.B.: Zertificate, Passwörter und API Token. Diesen werden im kluster sicher durch eien Secretmanager verwaltet und nur Deployments zugänglich gemacht, die darauf zugreifen dürfen | OpenBao |
| Service Mash | Ein Service Mash funktioniert im Prinzip wie ein Man in the Middle Angriff. Der Pod kommuniziert seinen Netzwerkverkehr ausschliesslich über einen Proxy, von dem er nicht weiß das er zwischen geschaltet ist. Dieser Proxy Handhabt TLS Kommunikation, sowie authentication und authorization | istio |
| Netzwerk Management | Kubernetes spannt seine eigenen netze auf um die zu managen und benötigt man ein Netzwerk Management addon. Dieses regelt auf TCP/IP ebene wer mit wehm im Cluster reden darf. Wie Traffic in den Cluster kommt und Verbindungen aus dem Kluster wieder raus gehen. | Calico |
