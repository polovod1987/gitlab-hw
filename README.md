# Домашнее задание к занятию «GitLab»
**Студент:** Страхов Игорь

---

## Задание 1. Развернуть GitLab локально и подключить gitlab-runner

### 1. Развёртывание GitLab
GitLab развёрнут локально на виртуальной машине через **Vagrant + VirtualBox** по материалам занятия.

На хостовой машине (Windows) добавлена запись в `hosts` для доступа к GitLab по имени:

`192.168.56.10 gitlab.localdomain`

> Скрин (дополнительно):  
![hosts](screenshots/01_hosts_windows.png)

### 2. Создан проект в GitLab
Создан проект: **gitlab-hw-strahov-igor**.

![project](screenshots/03_project_created.png)

### 3. Подключён gitlab-runner (Docker executor)
Для проекта зарегистрирован и запущен **project runner** в режиме **Docker executor** (runner-strahov-igor).

**Скриншоты настроек runner в проекте:**
- список раннеров (runner active/online);
- детали раннера.

![runners](screenshots/04_runners_list.png)
![runner-details](screenshots/05_runner_details.png)

---

## Задание 2. Запушить репозиторий в GitLab и настроить CI/CD

### 1. Репозиторий запушен в GitLab (origin изменён)
В локальном репозитории изменён `origin` на проект в GitLab и выполнен `git push` в ветку `main`.

### 2. CI/CD настроен через `.gitlab-ci.yml`
Файл **`.gitlab-ci.yml`** добавлен в корень репозитория (также приложен отдельным файлом в этом решении).

Содержимое:

```yaml
# CI/CD для ДЗ «GitLab»
# Студент: Страхов Игорь

stages:
  - lint
  - checks

lint_vagrantfile:
  stage: lint
  image: ruby:3.3-alpine
  script:
    - echo "CI pipeline for Страхов Игорь"
    - ruby -v
    - ruby -c Vagrantfile

check_expected_settings:
  stage: checks
  image: alpine:3.20
  script:
    - |
        set -e
        echo "Checking expected settings for Страхов Игорь"
        test -f Vagrantfile
        grep -q 'ip: "192.168.56.10"' Vagrantfile
        grep -q 'EXTERNAL_URL="http://gitlab.localdomain"' Vagrantfile
        grep -q 'apt-get install -y docker.io docker-compose' Vagrantfile
        echo "OK"
```

### 3. Pipeline успешно выполняется
Скриншоты успешных сборок:

**CI/CD → Pipelines (зелёный pipeline):**  
![pipelines](screenshots/06_pipelines_passed.png)

**Pipeline overview (jobs passed):**  
![pipeline-overview](screenshots/07_pipeline_overview_passed.png)


---

## Примечания по безопасности
Токены/пароли в репозиторий и отчёт не добавлялись (их нельзя публиковать).
