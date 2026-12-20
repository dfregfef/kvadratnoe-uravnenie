#!/bin/bash
# Помощник для создания истории коммитов: выполняет шаги по нажатию Enter.
set -e
echo "=== Помощник истории коммитов (ДЗ вариант 9) ==="
echo "Перед началом выполните шаг 5 из GITHUB_INSTRUKCIJA.md"
echo "(git init, первый коммит каркаса, привязка remote)."
read -rp "Нажмите Enter, чтобы начать серию коммитов разработки..." _
step() {  # step "файл-источник" "сообщение коммита"
  local src="$1" msg="$2"
  echo
  echo ">>> СЛЕДУЮЩИЙ ШАГ: git commit -m \"$msg\""
  read -rp "Нажмите Enter, чтобы выполнить этот шаг (Ctrl+C — прервать)..." _
  if [ -n "$src" ] && [ -f "$src" ]; then cp "$src" kvadratnoe_uravnenie.sh; chmod +x kvadratnoe_uravnenie.sh; fi
  if [ "$src" = "TESTS" ]; then git add tests/; fi
  if [ "$src" = "DOCS" ]; then git add GIT_INSTRUKCIJA.md GITHUB_INSTRUKCIJA.md stages/; fi
  git add kvadratnoe_uravnenie.sh 2>/dev/null || true
  git commit -m "$msg"
}
step stages/stage_01.sh "Добавлен каркас скрипта: шебанг, константы ANSI-цветов, служебные функции err/info/ok/warn"
step stages/stage_02.sh "Добавлен разбор параметров -h/--help и -a/--about: встроенная справка и сведения о программе"
step stages/stage_03.sh "Реализована функция проверки коэффициентов is_number (поддержка запятой как разделителя)"
step stages/stage_04.sh "Реализован интерактивный ввод коэффициентов с повторным запросом (read_coeff)"
step stages/stage_05.sh "Реализованы функции дробной арифметики calc/math_if/fmt на основе awk"
step stages/stage_06.sh "Добавлена функция вычисления дискриминанта"
step stages/stage_07.sh "Реализовано решение квадратного уравнения для D>0, D=0, D<0; добавлен разбор параметров запуска"
step stages/stage_08.sh "Добавлена обработка линейного случая a = 0 (включая b = 0 и c = 0)"
step stages/stage_09.sh "Исправлена ошибка вычислений при отрицательных коэффициентах: 0 - b вместо -b (запись --3 ломала awk)"
step stages/stage_10.sh "Исправлен разбор отрицательного первого коэффициента: -1 больше не считается неизвестным ключом"
step TESTS "Добавлены тестовые сценарии tests/run_tests.sh (21 сценарий) и сводка ожидаемых результатов"
step DOCS  "Добавлены инструкции по публикации (GitHub и GitVerse) и промежуточные версии скрипта"
echo
echo "=== Готово! Проверьте: git log --oneline ==="
echo "Затем: git push -u origin main"
