
INVENTORY=./inv.ini

PROVISION=./playbooks/playbook_aws_instance.yml

CLEANUP=./playbooks/playbook_ctl_containers.yml

CLOUDSTART=./playbooks/playbook_start.yml
CLOUDSTOP=./playbooks/playbook_stop.yml
CLOUDREBOOT=./playbooks/playbook_reboot.yml
CLOUDTERMINATE=./playbooks/playbook_terminate.yml
CLOOUDFULLREBOOT=./playbooks/playbook_fullreboot.yml

.PHONY: all provision start_cloud cleanup  nuke start stop restart  clean clean-volumes terminate_cloud stop_cloud reboot_cloud

all: provision

provision:
# 	echo "[local] 127.0.0.1 ansible_connection=local" > $(INVENTORY)
	ansible-playbook -i $(INVENTORY) $(PROVISION) -vvv

configure:
	ansible-playbook -i $(INVENTORY) -vvv

cleanup:
	ansible-playbook -i $(INVENTORY) $(CLEANUP) -e "make_target=clean-containers" -vvv

clean-volumes:
	ansible-playbook -i $(INVENTORY) $(CLEANUP) -e "make_target=clean-volumes" -vvv 

clean:
	ansible-playbook -i $(INVENTORY) $(CLEANUP) -e "make_target=clean" -vvv 

start:
	ansible-playbook -i $(INVENTORY) $(CLEANUP) -e "make_target=start" -vvv 

stop:
	ansible-playbook -i $(INVENTORY) $(CLEANUP) -e "make_target=stop" -vvv

restart:
	ansible-playbook -i $(INVENTORY) $(CLEANUP) -e "make_target=restart" -vvv

nuke:
	ansible-playbook -i $(INVENTORY) $(CLEANUP) -e "make_target=nuke" -vvv

creat_cloud:
# 	echo "[local] 127.0.0.1 ansible_connection=local" > $(INVENTORY)
	ansible-playbook -i $(INVENTORY) $(PROVISION) -e "instance_count=$(COUNT)"

start_cloud:
	ansible-playbook -i $(INVENTORY) $(CLOUDSTART) -e "action=start"

stop_cloud:
	ansible-playbook -i $(INVENTORY) $(CLOUDSTOP) -e "action=stop"

terminate_cloud:
	ansible-playbook -i $(INVENTORY) $(CLOUDTERMINATE) -e "action=terminate"

reboot_cloud:
	ansible-playbook -i $(INVENTORY) $(CLOUDREBOOT) -e "action=reboot"

fullreboot_cloud:
	ansible-playbook -i $(INVENTORY) $(CLOOUDFULLREBOOT) -e "action=fullreboot"


