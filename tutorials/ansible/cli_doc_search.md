# Search CLI Docs
- -s, --snippet; Show playbook snippet for these plugin types
```bash
ansible-doc -s file
ansible-inventory -i inventory --list
ansible-playbook -i inventory playbook.yml --syntax-check
ansible-playbook -i inventory playbook.yml --check --diff
ansible-config list
```
| Purpose | Command |
|---|---|
| Search for available modules | `ansible-doc -l` |
| View inventory parsing results | `ansible-inventory -i inventory --list` |
| Playbook syntax check (no connection) | `ansible-playbook -i inventory playbook.yml --syntax-check` |
| Dry run to preview changes | `ansible-playbook -i inventory playbook.yml --check --diff` |
| View available configuration options | `ansible-config list` |
