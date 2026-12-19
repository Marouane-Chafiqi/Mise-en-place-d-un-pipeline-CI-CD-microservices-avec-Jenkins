# TP 32 - CI/CD Jenkins + SonarQube + Docker Compose + Ngrok

## 1. Pre-requis
JDK 17, Maven, Git, Docker (+Compose), Jenkins, compte Ngrok, compte GitHub.

## 2. Lancer SonarQube + cloner le projet
Windows : `./setup.ps1`     |     Linux/Mac : `./setup.sh`
=> SonarQube sur http://localhost:9999 (admin / admin, change le mot de passe)

## 3. Sonar : projets + tokens
My Account > Security > Generate Token  (un pour car, un pour client)
Projects > Create project > "car" (key = car), puis "client" (key = client)

## 4. Jenkins
Plugins a installer : Pipeline, Git, GitHub, SonarQube Scanner.
- Manage Jenkins > Tools : Maven nomme EXACTEMENT `maven`
- Manage Jenkins > Credentials : ajouter 2 "Secret text" (token car / token client)
- Manage Jenkins > System > SonarQube servers :
    * `SonarQube-Car`    http://localhost:9999  credential = token car
    * `SonarQube-Client` http://localhost:9999  credential = token client
  (coche "Environment variables" / Add SonarQube server)
- New Item > Pipeline (ex: cicd-microservices)
    * GitHub project = URL du depot
    * Build Triggers : "GitHub hook trigger for GITScm polling"
    * Pipeline > Definition : "Pipeline script" -> colle le contenu du fichier Jenkinsfile
- Build Now (test manuel)

## 5. Ngrok + webhook
    ngrok config add-authtoken <TOKEN>
    ngrok http 8080
GitHub > repo > Settings > Webhooks > Add webhook :
- Payload URL : https://<xxxx>.ngrok-free.app/github-webhook/
- Content type : application/json
- Event : Just the push event
(Webhook sur TON fork, sinon pas de droits. Si ngrok redemarre, l'URL change.)

## 6. Verification
- Jenkins : Console Output, tous les stages verts
- Sonar : projets car et client avec "Last analysis"
- `docker ps` : conteneurs du dossier deploy/
- git commit + push => nouveau build automatique

## Depannage rapide
- Nom withSonarQubeEnv != nom dans Jenkins System => echec immediat
- "Cannot connect to Docker daemon" => lancer Jenkins avec un user qui a acces a Docker
  (Linux : `sudo usermod -aG docker jenkins` puis restart Jenkins)
- Sonar ne demarre pas sous Linux : `sudo sysctl -w vm.max_map_count=262144`
