# First Twelve Tasks
### Crond
```bash
ssh user@server
yum update -y --skip-broken --nobest
yum install cronie -y
systemctl status crond
crontab -e
# */5 * * * * echo hello > /tmp/cron_text
```
---
### Change Server Banner
- [inventory](../../Devops1/automate_servers/ansible.md)
```bash
# motd: message of the day
scp /home/thor/nautilus_banner root@stapp01:/etc/motd
# see banner
ssh root@stapp01
# all with ansible
touch inventory
touch playbook.yml
ansible -m ping -i inventory stapp03
ansible-playbook -i inventory playbook.yml
```
**playbook.yml**
```yml
---
- name: Copy custom MOTD file to servers
  hosts: all
  become: yes
  tasks:
    - name: Copy file to /etc/motd
      copy:
        src: /home/thor/nautilus_banner
        dest: /etc/motd
        owner: root
        group: root
        mode: '0644'
```
---