# Ввести email
$email = Read-Host "Введите ваш email для SSH-ключа"

# Проверка и запуск ssh-agent
$serviceName = "ssh-agent"
$service = Get-Service -Name $serviceName -ErrorAction SilentlyContinue
if (-not $service) {
    Write-Host "Служба $serviceName не найдена. Убедитесь, что OpenSSH установлен." -ForegroundColor Red
    exit 1
}
if ($service.Status -ne "Running") {
    Start-Service $serviceName
    Set-Service -Name $serviceName -StartupType Automatic
}

# Допустимые типы ключей
$keyTypes = @("ed25519", "rsa", "ecdsa")
$keyType = Get-Random -InputObject $keyTypes

# Убедиться, что .ssh существует
$sshDir = "$env:USERPROFILE\.ssh"
if (-not (Test-Path $sshDir)) {
    New-Item -ItemType Directory -Path $sshDir | Out-Null
}

# Генерация уникального имени
# Генерация уникального имени ключа
do {
    $randomNumber = Get-Random -Minimum 10000 -Maximum 99999
    $keyName = "id_$keyType$randomNumber"
    $keyPath = "$sshDir\$keyName"
} while ((Test-Path $keyPath) -or (Test-Path "$keyPath.pub"))


# Генерация ключа без пароля
Write-Host "🔧 Генерация SSH-ключа типа '$keyType' с именем '$keyName'..."
$genResult = ssh-keygen -t $keyType -f $keyPath -C $email -N ""
if ($LASTEXITCODE -ne 0 -or -not (Test-Path "$keyPath.pub")) {
    Write-Host "❌ Ошибка при генерации ключа." -ForegroundColor Red
    exit 1
}

# Добавление в агент
ssh-add $keyPath

# Вывод
Write-Host "`n✅ SSH-ключ создан и добавлен в агент:"
Write-Host "Тип ключа: $keyType"
Write-Host "🔐 Приватный ключ: $keyPath"
Write-Host "🔓 Публичный ключ: $keyPath.pub"
Write-Host "`n📋 Содержимое публичного ключа:"
Get-Content "$keyPath.pub"

Read-Host -Prompt "Нажмите Enter для выхода"