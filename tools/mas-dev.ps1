#Requires -Version 7.2
[CmdletBinding(SupportsShouldProcess)]
param(
    [Parameter(Mandatory)]
    [string] $DdlcPath,

    [ValidateSet('Check', 'Compile', 'Lint', 'Run')]
    [string] $Action = 'Check',

    [Alias('Profile')]
    [ValidatePattern('\A[a-zA-Z0-9][a-zA-Z0-9_-]{0,23}\z')]
    [string] $ProfileName = 'default'
)

$ErrorActionPreference = 'Stop'
if (-not $IsWindows) {
    throw 'Стенд рассчитан на нативный Windows.'
}

function Assert-LocalPath([string] $Path) {
    for ($current = $Path; $current; $current = Split-Path -Parent $current) {
        $item = Get-Item -LiteralPath $current -Force -ErrorAction SilentlyContinue
        if ($item -and ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
            throw "Точка перенаправления в пути стенда: $current"
        }
    }
}

function New-LocalDirectory {
    [CmdletBinding(SupportsShouldProcess)]
    param([string] $Path)

    Assert-LocalPath $Path
    if ($PSCmdlet.ShouldProcess($Path, 'Создать или использовать каталог стенда')) {
        [IO.Directory]::CreateDirectory($Path).FullName
    }
}

function Invoke-SdkPython([string] $Name, [string[]] $Arguments) {
    $start = [Diagnostics.ProcessStartInfo]::new($python)
    $start.WorkingDirectory = $repo
    $start.UseShellExecute = $false
    $start.CreateNoWindow = $true
    $start.RedirectStandardOutput = $true
    $start.RedirectStandardError = $true
    foreach ($key in @($start.Environment.Keys)) {
        if ($key -match '^(PYTHON|RENPY_|ANDROID_PRIVATE$|ANDROID_ARGUMENT$)') {
            [void] $start.Environment.Remove($key)
        }
    }
    $start.Environment['PYTHONPATH'] = "$runtime\Lib;$sdk\lib\pythonlib2.7"
    $start.Environment['PYTHONIOENCODING'] = 'utf-8'
    $start.Environment['APPDATA'] = $appData
    $start.Environment['LOCALAPPDATA'] = $appData
    $start.Environment['USERPROFILE'] = $appData
    $start.Environment['TEMP'] = $temp
    $start.Environment['TMP'] = $temp
    $start.Environment['RENPY_DISABLE_BACKUPS'] = 'I take responsibility for this.'
    foreach ($entry in (@('-O', '-s', '-B', '-u') + $Arguments)) {
        $start.ArgumentList.Add($entry)
    }

    $stdout = [IO.FileStream]::new((Join-Path $output "$Name.stdout.log"), 'CreateNew', 'Write', 'Read', 1)
    try {
        $stderr = [IO.FileStream]::new((Join-Path $output "$Name.stderr.log"), 'CreateNew', 'Write', 'Read', 1)
        try {
            Write-Information "Ren'Py/Python — $Name" -InformationAction Continue
            $process = [Diagnostics.Process]::Start($start)
            try {
                $copyOut = $process.StandardOutput.BaseStream.CopyToAsync($stdout)
                $copyErr = $process.StandardError.BaseStream.CopyToAsync($stderr)
                $process.WaitForExit()
                [Threading.Tasks.Task]::WaitAll(@($copyOut, $copyErr))
                if ($process.ExitCode -ne 0) {
                    throw "Шаг $Name завершился с кодом $($process.ExitCode). Диагностика: $output"
                }
            } finally {
                $process.Dispose()
            }
        } finally {
            $stderr.Dispose()
        }
    } finally {
        $stdout.Dispose()
    }
}

$repo = Split-Path -Parent $PSScriptRoot
$source = Join-Path $repo 'Monika After Story'
$ddlc = Get-Item -LiteralPath $DdlcPath
if (-not $ddlc.PSIsContainer) {
    throw "Укажите каталог установки DDLC: $DdlcPath"
}

$archives = foreach ($name in 'audio', 'images', 'scripts', 'fonts') {
    $file = Join-Path $ddlc.FullName "game/$name.rpa"
    Assert-LocalPath $file
    if (-not (Test-Path -LiteralPath $file -PathType Leaf) -or (Get-Item -LiteralPath $file).Length -eq 0) {
        throw "Отсутствует или пуст обязательный архив DDLC: $file"
    }
    $file
}

if (-not $PSCmdlet.ShouldProcess($repo, "Подготовить стенд MAS и выполнить $Action")) {
    return
}

$local = New-LocalDirectory (Join-Path $repo '.local/mas-dev')
$id = [guid]::NewGuid().ToString('N').Substring(0, 12)
$sdk = Join-Path $local 'sdk'
$output = New-LocalDirectory (Join-Path $repo ".artifacts/mas-dev/$id")
Write-Information "Диагностика: $output" -InformationAction Continue
Assert-LocalPath $sdk
if (-not (Test-Path -LiteralPath $sdk)) {
    $install = New-LocalDirectory (Join-Path $local "install-$id")
    $version = '6.99.12.4'
    $archiveName = "renpy-$version-sdk.zip"
    $zip = Join-Path $install $archiveName
    Invoke-WebRequest -Uri "https://www.renpy.org/dl/$version/$archiveName" -OutFile $zip
    if ((Get-FileHash -LiteralPath $zip -Algorithm SHA256).Hash -ne
        '51c89ab4b13bbe32bf6200b21255c6c8995a71ab3573891c004879a55f2becb0') {
        throw "Контрольная сумма SDK не совпала: $zip"
    }
    Expand-Archive -LiteralPath $zip -DestinationPath $install
    [IO.Directory]::Move((Join-Path $install "renpy-$version-sdk"), $sdk)
    Remove-Item -LiteralPath $zip
    [IO.Directory]::Delete($install)
}

$runtime = Join-Path $sdk 'lib/windows-i686'
$python = Join-Path $runtime 'python.exe'
$engine = Join-Path $sdk 'renpy.py'
foreach ($path in $python, $engine, (Join-Path $runtime 'Lib'), (Join-Path $sdk 'lib/pythonlib2.7')) {
    Assert-LocalPath $path
    if (-not (Test-Path -LiteralPath $path)) {
        throw "Неполная установка SDK: $path"
    }
}

$work = New-LocalDirectory (Join-Path $local "runs/$id")
$project = Join-Path $work 'project'
$game = New-LocalDirectory (Join-Path $project 'game')
$temp = New-LocalDirectory (Join-Path $work 'tmp')
$profileRoot = $work
if ($Action -eq 'Run') {
    $profileRoot = New-LocalDirectory (Join-Path $local "profiles/$ProfileName")
}
$appData = New-LocalDirectory (Join-Path $profileRoot 'AppData')
$lockPath = Join-Path $profileRoot '.lock'
Assert-LocalPath $lockPath
try {
    $profileLock = [IO.File]::Open($lockPath, 'OpenOrCreate', 'ReadWrite', 'None')
} catch [IO.IOException] {
    throw "Профиль занят или недоступен: $profileRoot"
}
try {
    # Проверяем весь тестовый профиль, в том числе оба шаблона поиска DDLC.
    $link = Get-ChildItem -LiteralPath $appData -Force -Recurse -Attributes ReparsePoint | Select-Object -First 1
    if ($link) {
        throw "Точка перенаправления в тестовом профиле: $($link.FullName)"
    }
    $savedir = New-LocalDirectory (Join-Path $appData 'RenPy/Monika After Story')
    $revision = git -C $repo rev-parse HEAD
    if ($LASTEXITCODE -ne 0) {
        throw 'Не удалось определить ревизию исходников.'
    }
    $paths = @(git -C $repo -c core.quotepath=false ls-files --cached -- 'Monika After Story/')
    if ($LASTEXITCODE -ne 0) {
        throw 'Не удалось получить список отслеживаемых файлов проекта.'
    }
    $paths += @(git -C $repo -c core.quotepath=false ls-files --others --exclude-standard -- 'Monika After Story/game/')
    if ($LASTEXITCODE -ne 0) {
        throw 'Не удалось получить список новых файлов игры.'
    }
    $prefix = 'Monika After Story/'
    foreach ($path in $paths) {
        $relative = $path.Substring($prefix.Length)
        if ($relative -match '(^|/)(saves|cache)(/|$)|\.(rpyc|rpymc|pyc|pyo|rpa)$|(^|/)api_keys\.json$') {
            continue
        }
        $from = Join-Path $source $relative
        if (Test-Path -LiteralPath $from -PathType Leaf) {
            Assert-LocalPath $from
            $to = Join-Path $project $relative
            [void] [IO.Directory]::CreateDirectory((Split-Path -Parent $to))
            [IO.File]::Copy($from, $to)
        }
    }
    foreach ($archive in $archives) {
        [IO.File]::Copy($archive, (Join-Path $game (Split-Path -Leaf $archive)))
    }

    # Движок сообщает фактический каталог состояния после обработки --savedir.
    $diagnostic = Join-Path $game '_mas_dev_paths.rpy'
    if (Test-Path -LiteralPath $diagnostic) {
        throw "Имя сценария диагностики занято: $diagnostic"
    }
@'
init -978 python in mas_dev_paths:
    import os
    import renpy
    from store import mas_api_keys

    def canonical(path):
        return os.path.normcase(os.path.abspath(path))
    search_root = os.path.join(os.environ["APPDATA"], "RenPy")
    expected = os.path.join(search_root, "Monika After Story")
    if not renpy.windows or canonical(renpy.config.savedir) != canonical(expected):
        raise RuntimeError(u"Каталог сохранений MAS вне тестового профиля")
    if canonical(mas_api_keys.FILEPATH_KEYS) != canonical(os.path.join(expected, "api_keys.json")):
        raise RuntimeError(u"Путь api_keys.json вне тестового профиля")
    print(u"Каталог сохранений MAS: %s" % renpy.config.savedir)
    print(u"Путь api_keys.json: %s" % mas_api_keys.FILEPATH_KEYS)
    print(u"Корень поиска сохранений DDLC: %s" % search_root)
'@ | Set-Content -LiteralPath $diagnostic -Encoding utf8

    "HEAD=$revision", "project=$project", "profile=$appData", "savedir=$savedir" |
        Set-Content -LiteralPath (Join-Path $output 'paths.txt')
    Write-Information "Рабочая копия: $project" -InformationAction Continue
    Invoke-SdkPython 'version' @($engine, '--version')
    $reportedVersion = Get-Content -LiteralPath (Join-Path $output 'version.stderr.log') -Raw
    if ([string] $reportedVersion -notmatch "\ARen'Py 6\.99\.12\.4\.2187\s*\z") {
        throw "Нужен SDK Ren'Py 6.99.12.4. См. диагностику: $output"
    }
    Invoke-SdkPython 'archive' @((Join-Path $PSScriptRoot 'mas_dev_archive.py'), $game)
    $failedChecks = [Collections.Generic.List[string]]::new()
    $steps = switch ($Action) {
        'Check' { 'sprites'; 'compile'; 'lint' }
        default { $Action.ToLowerInvariant() }
    }
    foreach ($step in $steps) {
        try {
            if ($step -eq 'sprites') {
                Invoke-SdkPython $step @((Join-Path $PSScriptRoot 'ghactions.py'))
            } else {
                Invoke-SdkPython $step @($engine, $project, $step, '--savedir', $savedir)
            }
        } catch {
            if ($Action -ne 'Check') {
                throw
            }
            $failedChecks.Add($_.Exception.Message)
        }
    }
    if ($failedChecks.Count) {
        throw ($failedChecks -join [Environment]::NewLine)
    }
} finally {
    try {
        foreach ($name in 'log.txt', 'traceback.txt', 'errors.txt', 'log') {
            $path = Join-Path $project $name
            if (Test-Path -LiteralPath $path) {
                Copy-Item -LiteralPath $path -Destination $output -Recurse
            }
        }
    } finally {
        $profileLock.Dispose()
    }
}
