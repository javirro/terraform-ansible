# Ansible

## Pre-requirements

- Install python. In Linux:

```sh
sudo apt install -y python3 python3-pip
```

> Note
>
> In new distributions for Ubuntu/Debian installing packages with pip is not valid because instally packages globally could affect the correct functioning of the OS. An alternative to do this is using pipx. Pipx create automatically a virtual environment. In this case, run the following command (package request is already included in ansible)

```sh
pipx install "ansible>=10.2.0,<11.0.0"
```

To run ansible commands, execute commands inside the virtual env created 

```sh
source ~/.local/share/pipx/venvs/ansible/bin/activate
ansible-galaxy collection install -r requirements.yaml
```

https://docs.ansible.com/ansible/latest/installation_guide/intro_installation.html#installing-and-upgrading-ansible-with-pipx


## Understanding  Ansible

## Ansible Galaxy

 Ansible Galaxy is a free site for finding, downloading, and sharing community developed collections and roles. Use Galaxy to jump-start your automation project with great content from the Ansible community. Galaxy provides pre-packaged units of work such as roles, and collections. The collection format provides a comprehensive package of automation that may include multiple playbooks, roles, modules, and plugins.

https://galaxy.ansible.com/ui/


### Inventories

An inventory is simply the list of hosts (servers) that Ansible manages.
It tells Ansible *where* to run your tasks.



### Roles

A role is a standardized way to organize Ansible playbooks into reusable, modular components.
Instead of putting everything (installing Nginx, deploying your app, configuring DB, etc.) into one long playbook, you break it down into roles.

They are modules which define *what* is going to be made.


## Playbook

Ansible Playbooks provide a repeatable, reusable, simple configuration management and multimachine deployment system that is well suited to deploying complex applications. If you need to execute a task with Ansible more than once, you can write a playbook and put the playbook under source control. You can then use the playbook to push new configurations or confirm the configuration of remote systems.

Definetly, playbook is yaml file which defines where to run (which host from inventories) and what task (rol) is executed and in what order.