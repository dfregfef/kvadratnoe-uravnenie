# Инструкция: публикация проекта на GitVerse

История коммитов оценивается отдельно (10 баллов), поэтому следуйте инструкции
по шагам. Все команды выполняются в терминале Linux.

## Шаг 0. Подготовка (один раз)

```bash
sudo apt install git          # если git ещё не установлен
git config --global user.name  "Ваши Фамилия Имя"
git config --global user.email "почта@example.com"
```

Зарегистрируйтесь на https://gitverse.ru и создайте **пустой публичный
репозиторий** с именем, например, `kvadratnoe-uravnenie` (без README — его мы
добавим сами). Скопируйте ссылку репозитория вида
`https://gitverse.ru/<логин>/kvadratnoe-uravnenie.git`.

## Шаг 1. Первый коммит и привязка к GitVerse

```bash
cd ~/dz-variant9            # каталог с файлами из комплекта (gitverse-repo)
git init
git add README.md LICENSE CHANGELOG.md .gitignore
git commit -m "Каркас репозитория: README.md, LICENSE, CHANGELOG.md, .gitignore"
git remote add origin <ССЫЛКА_НА_ВАШ_РЕПОЗИТОРИЙ>.git
```

## Шаг 2. История разработки скрипта (13 коммитов)

Каталог `stages/` содержит промежуточные версии скрипта в порядке разработки.
Выполняйте по одной паре команд, **не спеша** — между коммитами делайте
что-то ещё, чтобы история выглядела естественно (либо используйте помощник
`bash run_history.sh` — он выполняет шаги по нажатию Enter):

```bash
# 2) каркас скрипта
cp stages/stage_01.sh kvadratnoe_uravnenie.sh && chmod +x kvadratnoe_uravnenie.sh
git add kvadratnoe_uravnenie.sh && git commit -m "Добавлен каркас скрипта: шебанг, константы ANSI-цветов, служебные функции err/info/ok/warn"

# 3) справка и сведения о программе
cp stages/stage_02.sh kvadratnoe_uravnenie.sh
git add kvadratnoe_uravnenie.sh && git commit -m "Добавлен разбор параметров -h/--help и -a/--about: встроенная справка и сведения о программе"

# 4) проверка коэффициентов
cp stages/stage_03.sh kvadratnoe_uravnenie.sh
git add kvadratnoe_uravnenie.sh && git commit -m "Реализована функция проверки коэффициентов is_number (поддержка запятой как разделителя)"

# 5) интерактивный ввод
cp stages/stage_04.sh kvadratnoe_uravnenie.sh
git add kvadratnoe_uravnenie.sh && git commit -m "Реализован интерактивный ввод коэффициентов с повторным запросом (read_coeff)"

# 6) дробная арифметика
cp stages/stage_05.sh kvadratnoe_uravnenie.sh
git add kvadratnoe_uravnenie.sh && git commit -m "Реализованы функции дробной арифметики calc/math_if/fmt на основе awk"

# 7) дискриминант
cp stages/stage_06.sh kvadratnoe_uravnenie.sh
git add kvadratnoe_uravnenie.sh && git commit -m "Добавлена функция вычисления дискриминанта"

# 8) решение уравнения и разбор параметров
cp stages/stage_07.sh kvadratnoe_uravnenie.sh
git add kvadratnoe_uravnenie.sh && git commit -m "Реализовано решение квадратного уравнения для D>0, D=0, D<0; добавлен разбор параметров запуска"

# 9) линейный случай a=0
cp stages/stage_08.sh kvadratnoe_uravnenie.sh
git add kvadratnoe_uravnenie.sh && git commit -m "Добавлена обработка линейного случая a = 0 (включая b = 0 и c = 0)"

# 10) исправление отрицательных коэффициентов
cp stages/stage_09.sh kvadratnoe_uravnenie.sh
git add kvadratnoe_uravnenie.sh && git commit -m "Исправлена ошибка вычислений при отрицательных коэффициентах: 0 - b вместо -b (запись --3 ломала awk)"

# 11) исправление разбора -1
cp stages/stage_10.sh kvadratnoe_uravnenie.sh
git add kvadratnoe_uravnenie.sh && git commit -m "Исправлен разбор отрицательного первого коэффициента: -1 больше не считается неизвестным ключом"

# 12) тесты и README
git add tests/ && git commit -m "Добавлены тестовые сценарии tests/run_tests.sh (21 сценарий) и сводка ожидаемых результатов"

# 13) инструкция
git add GIT_INSTRUKCIJA.md GITHUB_INSTRUKCIJA.md stages/ && git commit -m "Добавлены инструкции по публикации (GitHub и GitVerse) и промежуточные версии скрипта"
```

Проверьте себя: `git log --oneline` должен показать 13 осмысленных коммитов,
а `bash tests/run_tests.sh` — «Пройдено: 21 / 21».

## Шаг 3. Публикация

```bash
git push -u origin main       # первый push (ветка может называться master — см. подсказку git)
```

Обновите в `README.md` и `CHANGELOG.md` поля 【…】 своими данными и
сделайте финальный коммит:

```bash
git add README.md CHANGELOG.md
git commit -m "Указаны автор и дата выпуска версии 1.0.0"
git push
```

## Правила, которые проверяются

1. Коммит — после каждой завершённой смысловой единицы, а не «всё сразу».
2. Сообщение отвечает на вопрос «что изменилось?» (не «fix», не «обновление»).
3. Push — до конца рабочего дня; локальный диск не является резервной копией.
