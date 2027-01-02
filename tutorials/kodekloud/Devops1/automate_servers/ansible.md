# Ansible
- [Manage web server](../../../../tutorials/ansible/doc1.md)
- [Ansible playbook](https://docs.ansible.com/ansible/latest/playbook_guide/playbooks_intro.html)
- [cli docs](../../../../tutorials/ansible/cli_doc_search.md)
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
#### Main commands
```bash
ansible -m ping -i inventory all # [or host name]
ansible-playbook -i inventory playbook.yml
# test server configs, ssh user@host 'cli command'
sshpass -p '' ssh -o StrictHostKeyChecking=no tony@stapp01 -p 22 'stat /usr/src/appdata.txt'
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
### 3 - Copy file
```bash
cd /home/thor/ansible
touch inventory
touch playbook.yml
ansible -m ping -i inventory stapp03
ansible-playbook -i inventory playbook.yml
```
**inventory**
```ini
stapp01 ansible_host=stapp01 ansible_user=tony ansible_ssh_pass=Ir0nM@n ansible_become_password=Ir0nM@n
stapp02 ansible_host=stapp02 ansible_user=steve ansible_ssh_pass=Am3ric@ ansible_become_password=Am3ric@
stapp03 ansible_host=stapp03 ansible_user=banner ansible_ssh_pass=BigGr33n ansible_become_password=BigGr33n
```
**playbook.yml**
- Use `become: yes` because `/opt/itadmin` requires root to create.
```yaml
---
- name: Copy index.html to app servers
  hosts: all
  become: yes
  tasks:
    - name: Ensure /opt/itadmin exists
      file:
        path: /opt/itadmin
        state: directory

    - name: Copy index.html
      copy:
        src: /usr/src/itadmin/index.html
        dest: /opt/itadmin/index.html
```
---
### 4 - Create file in all app servers
**playbook.yml**
```yaml
---
- name: Create appdata.txt on all app servers
  hosts: all
  become: yes
  tasks:
    - name: Create blank file with owner and permissions
      file:
        path: /usr/src/appdata.txt
        state: touch
        mode: '0644'
        owner: "{{ ansible_user }}"
        group: "{{ ansible_user }}"
```
---
### 5 - Ping module
- [ssh config](https://github.com/GustavoViniciusdeMorais/LinuxAdmin/blob/main/ubuntu/ssh.md)
```bash
# config ssh connection from client to server
yum update --allowerasing -y
yum install iputils -y
ping -c 2 stapp02
ansible -m ping -i inventory stapp02
```
**inventory**
```ini
stapp01 ansible_host=stapp01 ansible_user=tony ansible_ssh_pass=Ir0nM@n
stapp02  ansible_host=stapp02 ansible_user=steve  ansible_ssh_pass=Am3ric@
stapp03 ansible_host=stapp03 ansible_user=banner  ansible_ssh_pass=BigGr33n

[all:vars]
ansible_ssh_common_args='-o StrictHostKeyChecking=no'
```
---
### 6 - Install package
**playbook.yml**
```yaml
---
- name: Update system and install chrony
  hosts: all
  become: yes
  tasks:
    - name: Update all packages
      yum:
        name: '*'
        state: latest
        skip_broken: yes

    - name: Install chrony
      yum:
        name: chrony
        state: present
        skip_broken: yes
```
---
### 7 - Config HTTP Service
**playbook.yml**
```yaml
---
- name: Install and configure httpd
  hosts: all
  become: yes
  tasks:
    - name: Install httpd
      yum:
        name: httpd
        state: present

    - name: Start httpd service
      service:
        name: httpd
        state: started
        enabled: yes

    - name: Create index.html with content
      blockinfile:
        path: /var/www/html/index.html
        create: yes
        block: |
          Welcome to XfusionCorp!

          This is  Nautilus sample file, created using Ansible!

          Please do not modify this file manually!

    - name: Set file ownership and permissions
      file:
        path: /var/www/html/index.html
        owner: apache
        group: apache
        mode: '0777'
```
---
### 8 - Simple config httpd service
**playbook.yml**
```yaml
---
- name: Install and enable httpd
  hosts: all
  become: yes
  tasks:
    - name: Install httpd
      yum:
        name: httpd
        state: present

    - name: Start httpd service
      service:
        name: httpd
        state: started
        enabled: yes
```
---
### 9 - Config ACLs
**playbook.yml**
```yaml
---
- name: Configure dir
  hosts: all
  become: yes
  tasks:
    - name: Create directory
      file:
        path: /opt/data
        state: directory

- name: Configure stapp01
  hosts: stapp01
  become: yes
  tasks:
    - name: Create file
      file:
        path: /opt/data/blog.txt
        state: touch
        owner: root
        group: root
        mode: '0644'

    - name: Set ACL
      acl:
        path: /opt/data/blog.txt
        entity: tony
        etype: group
        permissions: r
        state: present

- name: Configure stapp02
  hosts: stapp02
  become: yes
  tasks:
    - name: Create file
      file:
        path: /opt/data/story.txt
        state: touch
        owner: root
        group: root
        mode: '0644'

    - name: Set ACL
      acl:
        path: /opt/data/story.txt
        entity: steve
        etype: user
        permissions: rw
        state: present

- name: Configure stapp03
  hosts: stapp03
  become: yes
  tasks:
    - name: Create file
      file:
        path: /opt/data/media.txt
        state: touch
        owner: root
        group: root
        mode: '0644'

    - name: Set ACL
      acl:
        path: /opt/data/media.txt
        entity: banner
        etype: group
        permissions: rw
        state: present
```
---
### 10 - Config httpd and edit index.html
**playbook.yml**
```yaml
---
- name: Install and enable httpd
  hosts: all
  become: yes
  tasks:
    - name: Install httpd
      yum:
        name: httpd
        state: present

    - name: Start httpd service
      service:
        name: httpd
        state: started
        enabled: yes
    
    - name: Clear index.html before writing
      copy:
        content: ""
        dest: /var/www/html/index.html
        owner: apache
        group: apache
        mode: '0744'

    - name: Add Nautilus sample content
      lineinfile:
        path: /var/www/html/index.html
        line: "This is a Nautilus sample file, created using Ansible!"
        create: yes

    - name: Add welcome line at top
      lineinfile:
        path: /var/www/html/index.html
        line: "Welcome to xFusionCorp Industries!"
        insertbefore: BOF

    - name: Set file ownership and permissions
      file:
        path: /var/www/html/index.html
        owner: apache
        group: apache
        mode: '0744'
```
**clearfile.yml**
```yml
---
- name: Clear file
  hosts: all
  become: yes
  tasks:
    - name: Clear file index.html
      copy:
        content: ""
        dest: /var/www/html/index.html
        owner: apache
        group: apache
        mode: '0655'
```
---
### 11 - Ansible jinja2 template
**1. Update `/home/thor/ansible/playbook.yml`**
```yaml
---
- hosts: stapp03
  become: yes
  become_user: root
  roles:
    - role/httpd
```
**2. Create Jinja2 template**
```bash
cd /home/thor/
mkdir -p ansible/role/httpd/templates
cat > /home/thor/ansible/role/httpd/templates/index.html.j2 <<'EOF'
This file was created using Ansible on {{ inventory_hostname }}
EOF
mkdir -p role/httpd/tasks
# after all, run
ansible-playbook -i inventory playbook.yml
```
**3. Add task in `/home/thor/ansible/role/httpd/tasks/main.yml`**
```yaml
---
- name: Install httpd
  yum:
    name: httpd
    state: present

- name: Start httpd
  service:
    name: httpd
    state: started
    enabled: yes

- name: Deploy index.html template
  template:
    src: index.html.j2
    dest: /var/www/html/index.html
    owner: "{{ ansible_user }}"
    group: "{{ ansible_user }}"
    mode: '0655'
```
---
### Always 13 - Ansible Conditionals
**playbook.yml**
```yml
---
- name: Conditionals
  hosts: all
  become: yes
  tasks:
    - name: stapp01
      copy:
        src: /usr/src/itadmin/blog.txt
        dest: /opt/itadmin/blog.txt
        owner: "{{ ansible_user }}"
        group: "{{ ansible_user }}"
        mode: '0644'
      when: ansible_nodename == "stapp01"
      
    - name: stapp02
      copy:
        src: /usr/src/itadmin/story.txt
        dest: /opt/itadmin/story.txt
        owner: "{{ ansible_user }}"
        group: "{{ ansible_user }}"
        mode: '0644'
      when: ansible_nodename == "stapp02"

    - name: stapp03
      copy:
        src: /usr/src/itadmin/media.txt
        dest: /opt/itadmin/media.txt
        owner: "{{ ansible_user }}"
        group: "{{ ansible_user }}"
        mode: '0644'
      when: ansible_nodename == "stapp03"
```
---
