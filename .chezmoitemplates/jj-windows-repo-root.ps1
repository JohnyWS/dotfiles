$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = New-Object System.Text.UTF8Encoding
$path = [Text.Encoding]::UTF8.GetString([Convert]::FromBase64String('{{ . | b64enc }}'))
if ($path -notmatch '^(?:[A-Za-z]:[\\/]|[\\/]{2}[^\\/]+[\\/][^\\/]+)') {
    throw 'privateRepoRoot must be an absolute Windows directory path.'
}
$path = [IO.Path]::GetFullPath($path)
$volume = [IO.Path]::GetPathRoot($path)
$current = $volume
if ($volume -match '^[a-zA-Z]:') {
    $current = $volume.ToUpperInvariant()
}
foreach ($component in ($path.Substring($volume.Length) -split '\\' | Where-Object { $_ })) {
    $matches = @(Get-ChildItem -LiteralPath $current -Directory -Force |
        Where-Object { [string]::Equals($_.Name, $component, [StringComparison]::OrdinalIgnoreCase) })
    $exact = @($matches | Where-Object { $_.Name -ceq $component })
    if ($exact.Count -eq 1) {
        $current = $exact[0].FullName
    } elseif ($matches.Count -eq 1) {
        $current = $matches[0].FullName
    } else {
        throw 'privateRepoRoot must point to an existing, unambiguous directory.'
    }
}
$current.Replace('\', '/').TrimEnd('/') + '/'
