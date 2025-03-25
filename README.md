# Dashboard-UI
  - [Подготовка окружения](#подготовка-окружения)
  - [Проверка микросервиса](#проверка-работы-микросервиса)
  - [Деплой микросервиса в контейнере](#деплой-микросервиса-в-контейнере)

## Подготовка окружения

 1. Установи `yarn` версии 1.22.22 или выше

 ```bash
$ curl -sS https://dl.yarnpkg.com/debian/pubkey.gpg | sudo apt-key add -
$ echo "deb https://dl.yarnpkg.com/debian/ stable main" | sudo tee /etc/apt/sources.list.d/yarn.list
$ sudo apt update
$ sudo apt install yarn -y
$ yarn --version # проверить версию yarn
 ```

 2. Установи Node.js v16

 ```bash
$ curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.5/install.sh | bash # если nvm еще не установлен
$ source ~/.bashrc
$ nvm install 16 # если node.js 16 еще не установлен
$ nvm use 16
$ node --version проверить версию node.js
 ```

3. Склонируй проект

```bash
$ git clone git@otusteam.gitlab.yandexcloud.net:devops/devops-2025-01/avbesolov/dashboard-ui.git
```

4. Установи зависимости проекта

```bash
$ cd dashboard-ui
$ yarn install
```

5. Подготовь `.env`-файл

Пример файла:
```bash
$ cat << EOF > .env
USERS_API_BASE_URL="http://158.160.139.159:3002"
DOCUMENTS_API_BASE_URL="http://158.160.139.159:3001"
PORT=3000
HOST="127.0.0.1"
EOF
```

6. Выполни сборку проекта

```bash
$ yarn build
```

7. Запусти сервис

```bash
$ yarn global add serve
$ nohup serve -s build > serve.log 2>&1 &
```

## Проверка работоспособности микросервиса

! Не забудь проверить, доступны ли `users-api` и `documents-api` из среды, в которой ты запускаешь `dashboard-ui`

```bash
$ curl {DOCUMENTS_API_BASE_URL}/documents/health-check
```

Успешно запущенный микросервис возвращает подобный ответ:

```json
{
  "configuration":{
    "database_host":"127.0.0.1",
    "database_port":"5432",
    "database_username":"garantme",
    "database_password":"yours_db_password",
    "database_name":"otus_users_db",
    "host":"0.0.0.0",
    "port":"3002"
  },
  "createdDocumentsCount":9
}
```

```bash
$ curl {USERS_API_BASE_URL}/users/health-check
```

Успешно запущенный микросервис возвращает подобный ответ:

```json
{
  "configuration":{
    "database_host":"127.0.0.1",
    "database_port":"5432",
    "database_username":"garantme",
    "database_password":"yours_db_password",
    "database_name":"otus_users_db",
    "host":"0.0.0.0",
    "port":"3001"
  },
  "createdUsersCount":9
}
```

Если **API** недоступны или что-то не так с `.env`, ты увидишь плашку о недоступности сервиса на главной странице приложения.

В случае успеха приложение будет доступно по адресу `http://{HOST_URL}:3000`

---

## Деплой микросервиса в контейнере

1. Устанави `docker`, если необходимо. Описано [тут](https://otusteam.gitlab.yandexcloud.net/devops/devops-2025-01/avbesolov/deploy-app#%D1%83%D1%81%D1%82%D0%B0%D0%BD%D0%BE%D0%B2%D0%BA%D0%B0-dockera)


2. Подготовь `.env`-файл

Пример файла:
```bash
$ cat << EOF > .env
USERS_API_BASE_URL="http://158.160.30.19:3002"
DOCUMENTS_API_BASE_URL="http://158.160.30.19:3001"
PORT="3000"
HOST="db" # Название контейнера с СУБД
EOF
```

3. Собери образ

```bash
$ docker build -t besolov/dashboard-ui:v1 .
```

4. Задеплой контейнер с микросервисом

```bash
$ docker run -d -p 3000:3000 --network my-network --name dashboard-ui besolov/dashboard-ui:v1
```

Приложение будет доступно по адресу `http://{HOST_URL}:3000`
