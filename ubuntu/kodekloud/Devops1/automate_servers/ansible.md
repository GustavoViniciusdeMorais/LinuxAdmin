# Ansible
- [Manage web server](../../../../ubuntu/ansible/doc1.md)
```bash
apt search --names-only '^ansible$'
apt install ansible -y
ansible -h
-i specify inventory host path
-m Module Name of the action to execute (default=command)
-a 'opt1=val1 opt2=val2' Command args (params)
--become Run operations with become (does not imply password prompting)
--become-user BECOME_USER Run operations as this user (default=root)
```
---
### 1 - Create inventory
```bash
cd /home/thor/playbook/
touch inventory
ansible -m ping -i inventory all
ansible-playbook -i inventory playbook.yml
```
#### inventory file
```ini
[AppServer2]
stapp02 ansible_host=stapp02 ansible_user=steve ansible_password='a@'
```
---
