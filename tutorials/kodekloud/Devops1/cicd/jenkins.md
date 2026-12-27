# CI CD With Jenkins
### Install
```bash
ssh root@jenkins
cat /etc/*release*
# add jenkins repo following 
# (https://www.jenkins.io/doc/book/installing/linux)
apt update -y
apt install fontconfig openjdk-21-jre -y
wget -h

wget -O /etc/apt/keyrings/jenkins-keyring.asc \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc]" \
  https://pkg.jenkins.io/debian-stable binary/ | tee \
  /etc/apt/sources.list.d/jenkins.list > /dev/null
apt update
apt install jenkins -y
service jenkins status

cat /var/lib/jenkins/secrets/initialAdminPassword
# The next steps are in the jenkins UI

```
### Job Install Package
```bash
# UI create the $PACKAGE variable for the job
sshpass -p '' ssh -o StrictHostKeyChecking=no natasha@ststor01 echo " 'password' | sudo -S yum install -y $PACKAGE"
```
### CronJob Logs
```bash
ssh jenkins@jenkins

ssh-keygen -t rsa
cat .ssh/id_rsa.pub

ssh-copy-id banner@stapp03
ssh-copy-id natasha@ststor01
# just test ssh
ssh banner@stapp03

# UI create job type SCM
# cron time */12 * * * *
scp banner@stapp03:/var/log/httpd/access_log .
scp banner@stapp03:/var/log/httpd/error_log .

scp access_log error_log natasha@ststor01:/usr/src/devops
```
### Job Backup DB SQL
```bash
# generate ssh-key again as previous tutorial
ssh-copy-id natasha@ststor01
# schedule time is */10 * * * *
# job commands are:
ssh tony@stapp01 \
"mysqldump -u kodekloud_roy --password=asdfgdsd kodekloud_db01" \
> db_$(date +%F).sql

scp db_$(date +%F).sql natasha@ststor01:/home/natasha/db_backups

```
---
### Computer Nodes
UI Configs
- manage/pluginManager/available add ssh, ssh credentials and build agents
- manage/credentials/store/system/domain/_/ (tony and pass for ssh)
- manage/computer add node (computer/App_server_1/configure)
  - name is App_server_1
  - remote root dir /home/tony/jenkins
  - labels App_server_1 : stapp01
  - usage: only build jobs with label
  - launch method is ssh: host (stapp01), crendentials (tony), manually trusted host key
  - at status screen click at relaunch button

```bash
ssh tony@stapp01
sudo su
yum update -y
dnf install -y java-17-openjdk -y
alternatives --config java
```
---
### Deploy Pipeline
UI Configs<br>
The pipeline will use the node, so the node label must be stapp01<br>
The dir /tmp/app must not exist to click finish task button<br>
Get the git repo link with Gitea https link to git clone command<br>
- manage/pluginManager/available add ssh, ssh credentials and build agents, Git, Pipeline (usually preinstalled), Publish Over SSH (optional)
- manage/credentials/store/system/domain/_/: add credential for `sarah` (password `Sarah_pass123`) — ID e.g. `sarah-ssh`
- manage/computer/new node (computer/App_Server_1/configure)
  - name: `App Server 1`
  - remote root dir: `/home/sarah/jenkins_agent`
  - labels: `stapp01`
  - usage: only build jobs with label `stapp01`
  - launch method: SSH — host `stapp01`, credentials `sarah-ssh`, manually trusted host key
  - click Save, then on status page click **Relaunch agent**

- New Item → name `nautilus-webapp-job` → type **Pipeline** (NOT Multibranch) → OK
  - Pipeline → Definition: **Pipeline script**
  - Paste:
```groovy
pipeline {
    agent { label 'stapp01' }
    stages {
        stage('Deploy') {
            steps {
                sh '''
                rm -rf /tmp/app
                git clone https://3000-port-o7t6plnxgnvqtv2q.labs.kodekloud.com/sarah/web_app.git /tmp/app
                rm -rf /var/www/html/*
                cp -r /tmp/app/* /var/www/html/
                '''
            }
        }
    }
}
```
  - Save → **Build Now**

```bash
ssh sarah@stapp01
sudo su
yum update -y
dnf install -y java-17-openjdk -y
alternatives --config java
chown -R sarah:sarah /var/www/html
cd /var/www/html && git show -q
# jenkins
ssh jenkins@jenkins
jenkins --version
```
---
### Conditional Pipeline
Use the same bash instructions as previous.
```groovy
pipeline {
    agent { label 'stapp01' }
    parameters {
        string(name: 'BRANCH', defaultValue: 'master', description: 'Branch to deploy')
    }
    stages {
        stage('Deploy') {
            steps {
                sh """
                cd /var/www/html
                git fetch origin
                git clean -fd
                git checkout -f ${params.BRANCH}
                git reset --hard origin/${params.BRANCH}
                """
            }
        }
    }
}
```
---
### Git push Pipeline
##### Recommended: Freestyle job
UI Configs
- manage/pluginManager/available: install **Git**, **Gitea**, **Generic Webhook Trigger**, **SSH Build Agents**, **Credentials** — restart Jenkins
- manage/credentials/store/system/domain/_/: add `sarah` / `Sarah_pass123` (ID `sarah-gitea`)
- manage/computer/new node (computer/App_Server_1/configure)
  - name: `App Server 1`
  - remote root dir: `/home/sarah/jenkins_agent`
  - labels: `stapp01`
  - usage: only build jobs with label `stapp01`
  - launch: SSH — host `stapp01`, credentials `sarah`, manually trusted host key
  - Save → **Relaunch agent**
- Also add the gitea with repo url and sarah user in the jenkins systems configs
- New Item → `devops-app-deployment` → **Freestyle project** → OK
  - **Restrict where this project can be run**: `stapp01`
  - **Triggers**: Generic Webhook Trigger
    - Token: gustavo
  - **Build Environment**: none
  - **Build Steps** → **Execute shell**:

```bash
cd /home/sarah/web
git fetch origin
git checkout master
git reset --hard origin/master
echo 'Sarah_pass123' | sudo -S cp -a /home/sarah/web/. /var/www/html/
echo 'Sarah_pass123' | sudo -S systemctl restart httpd
# OR
rm -rf web
git clone repo-url 
cd web
sshpass -p "storage-server-pass" scp -r -o StrictHostKeyChecking=no ./* sarah@stapp01:/var/www/html/
# Passed only with, using the created node of name stapp01
cd /var/www/html
git fetch origin
git reset --hard origin/master
```
  - Save

###### Fixed with webhook, must use
```
Add plugin of name Generic Webhook Trigger Plugin
In the job configurations, select trigger
add the token of name gustavo

In Gitea Webhook add the webhook of tipe gitea
Link is
https://8080-port-aa66rtuldp4yqccm.labs.kodekloud.com/generic-webhook-trigger/invoke?token=gustavo

```
###### Test pipeline
```bash
# On stapp01 as sarah
chown -R sarah:sarah /var/www/html
chown -R sarah:sarah /home/sarah/web
git config --global user.email "sarah@stratos.xfusioncorp.com"
git config --global user.name "sarah"
yum install rsync -y
# Exit sudo to commit as sarah
cd /home/sarah/web
echo "Welcome to the xFusionCorp Industries" > index.html
git add index.html
git commit -m "update index"
git push origin master
```
---
### Chained jobs
- Create a job to execute shell in Build Steps
  - Post-build Actions → Build other projects → Sec Job → check "Trigger only if build is stable"
- Create a second job
  - Config execute shell in Build Steps
```bash
ssh sarah@stapp01
sudo su
chown -R sarah:sarah /var/www/html
chown -R sarah:sarah /home/sarah/web
cd /var/www/html/
git remote -v
git show -q
yum update -y
dnf install -y java-17-openjdk -y
alternatives --config java
java --version

# first job
sshpass -p 'Sarah_pass123' ssh -o StrictHostKeyChecking=no sarah@stapp01 "cd /var/www/html && echo 'Sarah_pass123' | sudo -S git pull origin master"
# sec job
sshpass -p 'Sarah_pass123' ssh -o StrictHostKeyChecking=no sarah@stapp01 "echo 'Sarah_pass123' | sudo -S systemctl restart httpd"
```
---
### Mult stage pipeline single branch

**1. Update & push `index.html` (on stapp01 as sarah)**
```bash
cd /var/www/html
echo "Welcome to xFusionCorp Industries" > index.html
git add index.html && git commit -m "update index" && git push origin master
```

**2. Agent node (UI: Manage Jenkins → Nodes → New Node)**
- Name: `App Server 1`
- Remote root dir: `/home/sarah/jenkins_agent`
- Label: `stapp01`
- Launch: SSH — host `stapp01`, credentials `sarah` / `Sarah_pass123`, trust host key
- On stapp01: `dnf install -y java-17-openjdk` (if not installed), then **Relaunch agent**

**3. Pipeline job `deploy-job`** (New Item → Pipeline, NOT Multibranch)
```groovy
pipeline {
    agent { label 'stapp01' }
    stages {
        stage('Deploy') {
            steps {
                sh '''
                cd /var/www/html
                git fetch origin
                git reset --hard origin/master
                '''
            }
        }
        stage('Test') {
          steps {
              sh '''
              WEB_CONTENT=$(curl -sL http://stlb01:8091)
              FILE_CONTENT=$(cat /var/www/html/index.html)
              if [ "$WEB_CONTENT" == "$FILE_CONTENT" ]; then
                  echo "Validation Success"
              else
                  echo "Validation Failure"
                  exit 1
              fi
              '''
          }
        }
    }
}
```
