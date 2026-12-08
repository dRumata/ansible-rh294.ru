#!/bin/bash
mkdir /etc/ansible/facts.d -p
echo -e "[userfacts]\nusername=student\nhostname=ws-student" > /etc/ansible/facts.d/uniq.fact