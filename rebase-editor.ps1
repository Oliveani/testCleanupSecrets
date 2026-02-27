# Automated rebase editor - changes pick to e (edit) for specific commits
param($todoFile)

# Log to a debug file
$debugLog = Join-Path $PSScriptRoot "rebase-editor-debug.log"
"=== Rebase Editor Debug Log ===" | Set-Content $debugLog
"Todo file: $todoFile" | Add-Content $debugLog
"" | Add-Content $debugLog

# Read the todo file
$content = Get-Content $todoFile -Raw
"Original content:" | Add-Content $debugLog
$content | Add-Content $debugLog
"" | Add-Content $debugLog

# Commits to edit - these are the SHORT hashes Git will show in the rebase todo
$commitsToEdit = @(
    'b91bd2b',
    '98a5cb5',
    '5b0582d',
    '53e48f4',
    '19d687a',
    'a1e5732',
    '48eff88'
)

# Replace 'pick <commit>' with 'e <commit>' for each commit in our list
foreach ($commit in $commitsToEdit) {
    $pattern = "pick $commit"
    if ($content -match $pattern) {
        $content = $content -replace "pick $commit", "e $commit"
        "Replaced: pick $commit -> e $commit" | Add-Content $debugLog
    } else {
        "NOT FOUND: $commit" | Add-Content $debugLog
    }
}

"" | Add-Content $debugLog
"Modified content:" | Add-Content $debugLog
$content | Add-Content $debugLog

# Write back (git expects Unix line endings)
$content | Set-Content $todoFile -NoNewline
