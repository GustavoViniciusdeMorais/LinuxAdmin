## KodeKloud Devops
### servers
```bash
ssh tony@stapp01 -p 22
ssh steve@stapp02 -p 22
ssh banner@stapp03 -p 22

sshpass -p '' ssh -o StrictHostKeyChecking=no tony@stapp01 -p 22
sshpass -p '' ssh -o StrictHostKeyChecking=no steve@stapp02 -p 22

sshpass -p '' ssh -o StrictHostKeyChecking=no natasha@ststor01 -p 22

systemctl status [service]

yum install net-tools -y
yum install nano -y

ss -ntulp | grep 8080

```
- [lfcs essential cli](../lfcs_admin/essential_commands.md)
- [Linux 1](./Linux/linux1.md)
    - [Advanced 1](./Linux/advanced1.md)
    - [Level 2](./Linux/Level2/first_12_tasks.md)
- [Devops 1](./Devops1/devops1.md)
    - [Web Services 1](./Devops1/linux_services/web_services1.md)
    - [Web Services 2](./Devops1/linux_services/web_services2.md)
    - Version Control System
        - [Git](./Devops1/git_tasks/git1.md)
    - Virtualization
        - [Docker 1](./Devops1/docker_tasks/docker1.md)
        - [Kubernetes](./Devops1/k8s/kubernetes.md)
    - CI CD
        - [Jenkins](./Devops1/cicd/jenkins.md)
    - Automate Server Management
        - [Ansible](./Devops1/automate_servers/ansible.md)
