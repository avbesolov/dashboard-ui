.PHONY: lint build push

IMG_TAG := "v$(shell date "+%m-%d")"

lint:
	@echo -e "\033[38;5;208mCode linting...\033[0m"
	@yarn lint

build:
	@echo "USERS_API_BASE_URL=\"${USERS_API_BASE_URL}\"" > .env
	@echo "DOCUMENTS_API_BASE_URL=\"${DOCUMENTS_API_BASE_URL}\"" >> .env
	@echo "HOST=\"${HOST}\"" >> .env
	@echo "PORT=\"${PORT}\"" >> .env
	@echo -e "\033[38;5;208mBuilding image...\033[0m"
	@docker build -t ${DOCKER_HUB_USER}/${CI_PROJECT_NAME}:${IMG_TAG} .

push:
	@echo -e "\033[38;5;208mPushing image to dockerhub....\033[0m"
	@echo $(shell echo -n '${DOCKER_HUB_PASSWORD}' | base64 -d) | docker login -u ${DOCKER_HUB_USER} --password-stdin
	@docker push ${DOCKER_HUB_USER}/${CI_PROJECT_NAME}:${IMG_TAG}
