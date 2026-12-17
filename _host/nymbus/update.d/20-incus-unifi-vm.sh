#!/usr/bin/env bash
set -e

incus exec unifi -- apt update
incus exec unifi -- apt full-upgrade -y
