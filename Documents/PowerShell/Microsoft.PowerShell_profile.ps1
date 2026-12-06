# PowerShell Profile

# Use UTF-8 for console I/O and for text piped to native programs, so CJK
# output from jq, git, claude etc. is not garbled by the default code page.
# Setting [Console] encodings also switches the console code page to 65001,
# so no chcp call is needed. try/catch: these setters throw when there is no
# console attached (e.g. redirected or hosted sessions).
try {
    [Console]::InputEncoding  = [System.Text.Encoding]::UTF8
    [Console]::OutputEncoding = [System.Text.Encoding]::UTF8
    $OutputEncoding = [System.Text.UTF8Encoding]::new($false)
} catch {}

# Remove built-in aliases so Scoop-installed binaries take precedence
Remove-Item Alias:curl -ErrorAction SilentlyContinue
Remove-Item Alias:wget -ErrorAction SilentlyContinue

# Force curl to use Scoop version since System32\curl.exe takes PATH precedence
Set-Alias curl "$env:USERPROFILE\scoop\shims\curl.exe"

Set-Alias cla claude

# herdr completion (installed by install-03-cli-tools)
if (Get-Command herdr -ErrorAction SilentlyContinue) {
    herdr completion powershell | Out-String | Invoke-Expression
}
