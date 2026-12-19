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

## ScreenShots
<img width="595" height="378" alt="Capture d&#39;écran 2026-12-19 152919" src="https://github.com/user-attachments/assets/c7a7f9a5-9743-4ca7-a32d-ee6223793aa7" />
<img width="646" height="373" alt="Capture d&#39;écran 2026-12-19 153344" src="https://github.com/user-attachments/assets/16bc49e4-a021-4329-acb5-4f4c4e2691d6" />
<img width="766" height="288" alt="Capture d&#39;écran 2026-12-19 153352" src="https://github.com/user-attachments/assets/2aa25662-67c2-4856-bb99-814d2bf9b3fb" />
<img width="304" height="296" alt="Capture d&#39;écran 2026-12-19 153400" src="https://github.com/user-attachments/assets/b311784e-752c-46fc-9474-449214f6154d" />
<img width="718" height="407" alt="Capture d&#39;écran 2026-12-19 153414" src="https://github.com/user-attachments/assets/7c2a7340-777d-4a8b-8045-3330a07043b1" />


