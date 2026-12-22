$ErrorActionPreference = 'Stop'

Get-ChildItem -File -Filter 'ip_addr_info*.txt' |
    Where-Object { $_.Name -match '^ip_addr_info[1-9]\d*\.txt$' } |
    ForEach-Object {
        Remove-Item -LiteralPath $_.FullName
        if (-not (Test-Path -LiteralPath $_.FullName)) { "Deleted $($_.Name)" }
    }