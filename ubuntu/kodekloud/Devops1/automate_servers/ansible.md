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
[stapp03]
stapp03 ansible_host=stapp03 ansible_user=banner ansible_password='BgGr'
```
---
### 2 - Playbook simple task file
```bash
cd /home/thor/ansible
nano inventory
touch playbook.yml

ansible -m ping -i inventory all
ansible-playbook -i inventory playbook.yml
```
#### inventory file
```ini
[stapp01]
stapp01 ansible_host=stapp01 ansible_user=tony ansible_password='Ir0nM@n'
```
#### playbook.yml
```yml
---
- name: Create empty file
  hosts: all
  become: yes
  tasks:
    - name: Create /tmp/file.txt
      file:
        path: /tmp/file.txt
        state: touch
```
---
