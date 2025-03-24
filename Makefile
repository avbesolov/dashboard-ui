.PHONY: lint build push

IMG_TAG := "v$(shell date "+%m-%d")"

lint:
	@echo -e "\033[38;5;208mCode linting...\033[0m"
	@yarn lint

build:
	@printf 'USERS_API_BASE_URL="%s"\n' "${USERS_API_BASE_URL}" \
	'DOCUMENTS_API_BASE_URL="%s"\n' "${DOCUMENTS_API_BASE_URL}" \
	'HOST="%s"\n' "${HOST}" \
	'PORT="%s"\n' "${PORT}" > .env
	@echo -e "\033[38;5;208mBuilding image...\033[0m"
	@docker build -t ${DOCKER_HUB_USER}/${CI_PROJECT_NAME}:${IMG_TAG} .

push:
	@echo -e "\033[38;5;208mPushing image to dockerhub....\033[0m"
	@echo ${DOCKER_HUB_PASSWORD} | docker login -u ${DOCKER_HUB_USER} --password-stdin
	@docker push ${DOCKER_HUB_USER}/${CI_PROJECT_NAME}:${IMG_TAG}
