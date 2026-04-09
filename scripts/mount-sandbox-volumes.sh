#!/bin/bash
# mount_sandbox_volumes.sh

USER_ID=$1
CONTAINER_ID=$2

# File descriptor numbers passed from container runtime
SKILL_RFD=${SKILL_RFD:-6}
SKILL_WFD=${SKILL_WFD:-7}
UPLOAD_RFD=${UPLOAD_RFD:-8}
UPLOAD_WFD=${UPLOAD_WFD:-9}
OUTPUT_RFD=${OUTPUT_RFD:-10}
OUTPUT_WFD=${OUTPUT_WFD:-11}

# Create user directories if they don't exist
mkdir -p /srv/sandbox/users/${USER_ID}/{uploads,outputs}
chown -R nobody:nogroup /srv/sandbox/users/${USER_ID}

# Mount skills (shared, read-only)
mount -t 9p -o trans=fd,rfdno=$SKILL_RFD,wfdno=$SKILL_WFD,ro,nodev,nosuid,disable_file_handle_sharing \
  /srv/sandbox/skills /proc/${CONTAINER_ID}/root/mnt/skills

# Mount user uploads (read-only)
mount -t 9p -o trans=fd,rfdno=$UPLOAD_RFD,wfdno=$UPLOAD_WFD,ro,nodev,nosuid,disable_file_handle_sharing \
  /srv/sandbox/users/${USER_ID}/uploads /proc/${CONTAINER_ID}/root/mnt/uploads

# Mount user outputs (read-write, but controlled)
mount -t 9p -o trans=fd,rfdno=$OUTPUT_RFD,wfdno=$OUTPUT_WFD,rw,nodev,nosuid,disable_file_handle_sharing \
  /srv/sandbox/users/${USER_ID}/outputs /proc/${CONTAINER_ID}/root/mnt/outputs

echo "Mounted volumes for user ${USER_ID} in container ${CONTAINER_ID}"
