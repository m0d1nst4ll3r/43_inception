# Inception, a 42 common core project

[Subject](https://cdn.intra.42.fr/pdf/pdf/192349/en.subject.pdf)

## Starting note

This project is a work in progress. Check back often if you're interested!

## Description

Inception is a VM containing a docker config that runs containers in order to host a full static website. Mandatory containers are `nginx`, `wordpress`, `mariadb`.

This repo provides automation for building the project, including:

- A script to create and install a Debian 13 VirtualBox VM designed for headless mode
- A script to install docker and any dependencies and utilities on the VM after it has been created
- All the docker, nginx, wordpress, and mariadb config files necessary to run the website on the VM
- Instructions on how to interface with the VM using SSH and basic explanations on docker and the containers

VM install script: `vbox-install.sh`

VM post-install script: `vbox-post-install.sh`

## Instructions

### VM install instructions

1. Download debian 13 netinst iso.
2. Configure `vbox-install.sh` variables to fit your environment and preferences. Important vars: `ISO`, `USER`.
3. Run the script `vbox-install.sh`.

/-- More instructions on how to start the VM in headless mode and how to SSH into it --\

### VM post install instructions

/-- Instructions on how to SSH into VM, clone this repo there, and execute the script --\

### Docker instructions

/-- Instructions on how to make and test --\

## Resources

- Section B.4.11 of [the debian preseeding doc](https://www.debian.org/releases/trixie/arm64/apbs04.en.html)

- [VirtualBox VBoxManage doc](https://docs.oracle.com/en/virtualization/virtualbox/7.2/user/vboxmanage.html)

- LLM as a research tool
