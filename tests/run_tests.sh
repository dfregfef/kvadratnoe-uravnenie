#!/bin/bash
# Автоматический прогон тестовых сценариев kvadratnoe_uravnenie.sh
S="$(dirname "$0")/../kvadratnoe_uravnenie.sh"
PASS=0; TOTAL=0
check() {  # check "ОПИСАНИЕ" "ОЖИДАЕМЫЙ ФРАГМЕНТ" КОМАНДА...
  local name="$1" expect="$2"; shift 2
  TOTAL=$((TOTAL+1))
  local out; out="$("$@" 2>&1)"; local rc=$?
  if echo "$out" | grep -qF "$expect"; then
    PASS=$((PASS+1)); echo "[ OK ] $name"
  else
    echo "[FAIL] $name (код $rc; ожидалось: $expect)"
  fi
}
check_int() {  # интерактивный сценарий: check_int "ОПИСАНИЕ" "ВВОД" "ОЖИДАЕМЫЙ ФРАГМЕНТ"
  local name="$1" input="$2" expect="$3"
  TOTAL=$((TOTAL+1))
  local out; out="$(printf '%b' "$input" | "$S" 2>&1)"
  if echo "$out" | grep -qF "$expect"; then
    PASS=$((PASS+1)); echo "[ OK ] $name"
  else
    echo "[FAIL] $name (ожидалось: $expect)"
  fi
}
check "-h: справка"                    "КВАДРАТНОЕ УРАВНЕНИЕ" "$S" -h
check "--help: справка"                "КВАДРАТНОЕ УРАВНЕНИЕ" "$S" --help
check "-a: о программе"                "Текст индивидуального задания" "$S" -a
check "--about: о программе"           "Текст индивидуального задания" "$S" --about
check "1 -3 2 -> x1=2, x2=1"           "x2 = 1" "$S" 1 -3 2
check "1.5 -2.5 -0.75 -> D=10.75"      "10.75" "$S" 1.5 -2.5 -0.75
check "1,5 0 -2,25 -> x=1.224743"      "1.224743" "$S" 1,5 0 -2,25
check "1 2 1 -> x=-1 (D=0)"            "x = -1" "$S" 1 2 1
check "1 0 1 -> D<0, нет корней"       "действительных корней НЕТ" "$S" 1 0 1
check "2 1 1 -> D<0, нет корней"       "действительных корней НЕТ" "$S" 2 1 1
check "0 2 -8 -> линейное x=4"         "x = 4" "$S" 0 2 -8
check "0 0 5 -> решений нет"           "решений нет" "$S" 0 0 5
check "0 0 0 -> любое число"           "ЛЮБОМ x" "$S" 0 0 0
check "-1 5 -6 -> x1=2, x2=3"          "x2 = 3" "$S" -1 5 -6
check "abc 1 2 -> ошибка ввода"        "не является числом" "$S" abc 1 2
check "1 2 -> ошибка числа аргументов" "Ожидается 3 коэффициента" "$S" 1 2
check "1 2 3 4 -> ошибка аргументов"   "Ожидается 3 коэффициента" "$S" 1 2 3 4
check "-z -> неизвестный ключ"         "Неизвестный параметр" "$S" -z
check_int "интерактив: 1,-3,2"         "1\n-3\n2\n"   "x2 = 1"
check_int "интерактив: abc повтор"     "abc\n5\n1,5\n-4\n" "это не число"
check_int "интерактив: 0,4,10"         "0\n4\n10\n"   "x = -2.5"
echo "---------------------------------------------"
echo "Пройдено: $PASS / $TOTAL"
[ "$PASS" -eq "$TOTAL" ] && exit 0 || exit 1
