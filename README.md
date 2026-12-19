[Subject](https://cdn.intra.42.fr/pdf/pdf/192349/en.subject.pdf)

### Project init

Desired file structure:

```
./README.md
./DEV_DOC.md
./USER_DOC.md
./Makefile
./secrets/credentials.txt
./secrets/db_password.txt
./secrets/db_root_password.txt
./srcs/docker-compose.yml
./srcs/.env
./srcs/requirements/mariadb/Dockerfile
./srcs/requirements/mariadb/.dockerignore
./srcs/requirements/mariadb/tools/script.sh
./srcs/requirements/mariadb/conf/mariadb.conf
./srcs/requirements/nginx/... (same)
./srcs/requirements/wordpress/... (same)
```

Something that looks like this.

Steps:

1. Read/watch how docker works
2. Figure out what to put in docker-compose.yml (this is the core of everything)
3. Figure out what to put in each Dockerfile et al (how to setup wordpress, nginx, mariadb)
    - Dockerfile is what the container executes during build (I think) in docker syntax
    - sh files will contain extra build setup in shell syntax   we
    - conf files (etc) will have to be copied inside of the container (during setup)
4. Build Makefile with make build, make up, make down, make fclean, etc...
... (WIP)

### Questions

- Which system to put on the VM
    - I want the VM to not have UI (just CLI)
    - This is lighter simpler and more professional
- How to connect to the VM in ssh
- How to install everything that needs to be installed
    - I should make a .sh script for it

### Setup steps

1. Get VirtualBox, make a new VM, get Debian latest (current: Trixie) netinst (gets packages from the internet), and use it. VM settings: 2 core, 4 GB ram, 8 GB disk. Do not choose unattended install.
2. Boot the VM. Choose install, use default options. Use inception as name, '42.fr' as hostname, your login as user.

#### Details & Questions

- Why Debian -> simplest, lightweight
- Why no graphical UI -> because there's no need, you're a pro
