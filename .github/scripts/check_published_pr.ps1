$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $true

if ($env:PR_NUMBER -cnotmatch '^[1-9][0-9]*$' -or $env:PR_HEAD -cnotmatch '^[0-9a-f]{40}$') {
    throw 'Не указан корректный номер PR или полный HEAD'
}

$path = "repos/$env:GITHUB_REPOSITORY/pulls/$env:PR_NUMBER"
function Read-PullSnapshot {
    gh api $path --jq '{
        repository: {full_name: .base.repo.full_name},
        pull_request: {number, state, draft, body, user: (.user | {id, login, type}),
                       head: (.head | {sha, ref}), base: (.base | {sha, ref})}
    }'
}

$snapshot = Read-PullSnapshot
$event = $snapshot | ConvertFrom-Json -AsHashtable
$pull = $event.pull_request
if ($event.repository.full_name -cne $env:GITHUB_REPOSITORY -or
    $pull.number -ne [long]$env:PR_NUMBER -or $pull.head.sha -cne $env:PR_HEAD -or
    $pull.base.ref -cne 'personal/stable' -or $pull.state -cne 'open') {
    throw 'Опубликованный PR не соответствует ожидаемому репозиторию, ветке или HEAD'
}

$eventPath = [IO.Path]::GetTempFileName()
try {
    [IO.File]::WriteAllText($eventPath, $snapshot)
    go -C "$PSScriptRoot" run ./pr-body-lint --event-file $eventPath
    go -C "$PSScriptRoot" run ./coderabbit-comment-lint --event-file $eventPath
    if ((Read-PullSnapshot) -cne $snapshot) {
        throw 'PR изменился во время проверки. Нужен новый запуск для опубликованного состояния'
    }
}
finally {
    Remove-Item -LiteralPath $eventPath
}
