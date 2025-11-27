#!/bin/bash

#
# SYSTEM
#

function docker_login () {
  local user=usuariodagitlab
  local pass=senhadagitlab

  docker login registry.gitlab.com \
    --username $user \
    --password $pass
}
