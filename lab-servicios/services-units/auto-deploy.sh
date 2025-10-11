#!/bin/bash

REPO_DIR="/home/wess/Lab-Servicios"
BRANCH="deploy"
LOG_FILE="/var/log/auto-deploy.log"

cd $REPO_DIR || exit 1

CURRENT_COMMIT=$(git rev-parse HEAD)

git fetch origin $BRANCH >> $LOG_FILE 2>&1

REMOTE_COMMIT=$(git rev-parse origin/$BRANCH)

if [ "$CURRENT_COMMIT" != "$REMOTE_COMMIT" ]; then
	echo "$(date): Cambios dectectados, actualizando..." >> $LOG_FILE

	systemctl stop hello-node.service

	git checkout $BRANCH
	git pull origin $BRANCH >> $LOG_FILE 2>&1

	npm install >> $LOG_FILE 2>&1

	systemctl start hello-node.service
	
	echo "$(date): Deployment completado" >> $LOG_FILE
else
	echo "$(date): No hay cambios" >> $LOG_FILE
fi
