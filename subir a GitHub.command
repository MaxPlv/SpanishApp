#!/bin/bash
# Двойной клик по этому файлу зальёт содержимое папки в репозиторий
# https://github.com/MaxPlv/SpanishApp и включит нужную ветку.

cd "$(dirname "$0")" || exit 1
REPO="https://github.com/MaxPlv/SpanishApp.git"

echo "Папка: $PWD"
echo

if ! command -v git >/dev/null 2>&1; then
  echo "Не найден git. Установи Xcode Command Line Tools командой:"
  echo "    xcode-select --install"
  echo; read -r -p "Enter — закрыть"; exit 1
fi

# не тащим в репозиторий служебные файлы macOS
printf '.DS_Store\n' > .gitignore

if [ ! -d .git ]; then
  git init -q
  git remote add origin "$REPO"
else
  git remote set-url origin "$REPO" 2>/dev/null || git remote add origin "$REPO"
fi

touch .nojekyll
git add -A
git -c user.name="Max P" -c user.email="poleevmaxim@gmail.com" \
    commit -q -m "Español a diario" || echo "(нечего коммитить — файлы не менялись)"
git branch -M main

echo "Заливаю…"
if git push -u origin main; then
  echo
  echo "Готово."
  echo "Теперь один раз включи публикацию:"
  echo "  1. https://github.com/MaxPlv/SpanishApp/settings/pages"
  echo "  2. Source: Deploy from a branch · Branch: main · папка / (root) · Save"
  echo "  3. Через пару минут сайт будет тут:"
  echo "     https://maxplv.github.io/SpanishApp/"
else
  echo
  echo "Не пустило. Скорее всего нужен доступ. Самый простой путь:"
  echo "  1. Открой https://github.com/settings/tokens?type=beta"
  echo "  2. Generate new token → Repository access: Only select repositories → SpanishApp"
  echo "  3. Permissions → Repository permissions → Contents: Read and write"
  echo "  4. Скопируй токен (ghp_… или github_pat_…)"
  echo "  5. Запусти этот файл ещё раз: логин — MaxPlv, пароль — вставленный токен"
fi
echo
read -r -p "Enter — закрыть"
