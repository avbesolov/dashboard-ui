# Dashboard-UI
  - [Предустановка](#предустановка)
  - [Подготовка окружения](#подготовка-окружения)
  - [Клонирование проекта](#клонирование-проекта)
  - [Установка yarn](#установка-yarn)
  - [Подготовка окружения](#подготовка-окружения)
  - [Сборка микросервиса](#сборка-микросервиса)
  - [Запуск микросервиса](#запуск-микросервиса)
  - [Проверка микросервиса](#проверка-работы-микросервиса)
  - [Деплой микросервиса в контейнере](#деплой-микросервиса-в-контейнере)

## Предустановка

 1. Установите `yarn` версии 1.22.22 или выше.
 ```bash
$ curl -sS https://dl.yarnpkg.com/debian/pubkey.gpg | sudo apt-key add -
$ echo "deb https://dl.yarnpkg.com/debian/ stable main" | sudo tee /etc/apt/sources.list.d/yarn.list
$ sudo apt update
$ sudo apt install yarn -y
$ yarn --version # проверить версию yarn
 ```
 2. Установите Node.js v16
 ```bash
$ curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.5/install.sh | bash # если nvm еще не установлен
$ source ~/.bashrc
$ nvm install 16 # если node.js 16 еще не установлен
$ nvm use 16
$ node --version проверить версию node.js
 ```

## Клонирование проекта

```bash
$ git clone git@otusteam.gitlab.yandexcloud.net:devops/devops-2025-01/avbesolov/dashboard-ui.git
```

## Установка yarn

```bash
$ cd dashboard-ui
$ yarn install
```

## Подготовка окружения

Создайте файл `.env` с необходимыми переменными окружения

Пример файла:
```bash
$ cat << EOF > .env
USERS_API_BASE_URL="http://158.160.139.159:3002"
DOCUMENTS_API_BASE_URL="http://158.160.139.159:3001"
PORT=3000
HOST="127.0.0.1"
EOF
```

## Сборка микросервиса

```bash
$ yarn build
```

## Запуск микросервиса

```bash
$ yarn global add serve
$ nohup serve -s build > serve.log 2>&1 &
```

## Проверка работы микросервиса

! Не забудьте проверить, доступны ли `users-api` и `documents-api` из среды, в которой вы запускаете `dashboard-ui`

```bash
$ curl {DOCUMENTS_API_BASE_URL}/documents/health-check
```

Успешно настроенное приложение возвращает подобный ответ:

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

Успешно настроенное приложение возвращает подобный ответ:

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

Если **API** недоступны или что-то не так с `.env`, вы увидите ошибки на страницах `/users` и `/documents`

В случае успеха приложение будет доступно по адресу `http://{HOST_URL}:3000`

---

# Деплой микросервиса в контейнере

1. Устанавливаем докер при необходимости. Описано [тут](https://otusteam.gitlab.yandexcloud.net/devops/devops-2025-01/avbesolov/deploy-app#%D1%83%D1%81%D1%82%D0%B0%D0%BD%D0%BE%D0%B2%D0%BA%D0%B0-dockera)

2. Создайте файл `.env` с необходимыми переменными окружения

Пример файла:
```bash
$ cat << EOF > .env
USERS_API_BASE_URL="http://158.160.30.19:3002"
DOCUMENTS_API_BASE_URL="http://158.160.30.19:3001"
PORT="3000"
HOST="postgresql-db" # Название контейнера с СУБД
EOF
```

3. Собираем образ

```bash
$ docker build -t besolov/dashboard-ui:v1 .
```

4. Поднимаем контейнер с микросервисом

```bash
$ docker run -d -p 3000:3000 --network my-network --name dashboard-ui besolov/dashboard-ui:v1
```

Приложение будет доступно по адресу `http://{HOST_URL}:3000`
