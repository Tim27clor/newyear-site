param(
  [string]$remote = ""
)

# Простой скрипт для инициализации репозитория и пуша на GitHub
if (-not (Test-Path .git)) {
  git init
  git add .
  git commit -m "Initial commit"
  Write-Host "Локальный репозиторий создан."
} else {
  Write-Host "Репозиторий уже инициализирован."
}

if ($remote -ne "") {
  git remote add origin $remote 2>$null
  git branch -M main
  git push -u origin main
  Write-Host "Пуш выполнен (если задан удалённый репозиторий и есть права)."
} else {
  Write-Host "Не задан remote. Запустите скрипт с -remote 'https://github.com/you/repo.git' или добавьте удалённый репозиторий вручную."
}
