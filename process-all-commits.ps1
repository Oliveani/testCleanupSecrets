# Process all 7 commits with secrets
# This script assumes we're in the middle of a rebase and stopped at the first commit

Write-Host "=== PROCESSING ALL 7 COMMITS WITH SECRETS ===" -ForegroundColor Cyan

# COMMIT 1: b91bd2b - database-config.json (REMOVE)
Write-Host "`n[1/7] Processing b91bd2b - database-config.json" -ForegroundColor Yellow
if (Test-Path "config/database-config.json") {
    git rm config/database-config.json
    Write-Host "   Removed database-config.json" -ForegroundColor Gray
}
git commit --amend --no-edit --allow-empty
$result = git rebase --continue 2>&1
if ($result -match "Stopped at (\w+)") {
    Write-Host "   ✓ Commit 1 done, moved to next" -ForegroundColor Green
}

# COMMIT 2: 98a5cb5 - .env.production (REMOVE)
Write-Host "`n[2/7] Processing 98a5cb5 - .env.production" -ForegroundColor Yellow
if (Test-Path ".env.production") {
    git rm .env.production
    Write-Host "   Removed .env.production" -ForegroundColor Gray
}
git commit --amend --no-edit --allow-empty
$result = git rebase --continue 2>&1
if ($result -match "Stopped at (\w+)") {
    Write-Host "   ✓ Commit 2 done, moved to next" -ForegroundColor Green
}

# COMMIT 3: 5b0582d - LegacyDatabaseConfig.java (CLEAN)
Write-Host "`n[3/7] Processing 5b0582d - LegacyDatabaseConfig.java" -ForegroundColor Yellow
$javaFile = "src/main/java/com/govalta/helloworld/config/LegacyDatabaseConfig.java"
if (Test-Path $javaFile) {
    $content = Get-Content $javaFile -Raw
    $content = $content -replace 'DB_PASSWORD = ".*?"', 'DB_PASSWORD = "${env.DB_PASSWORD}"'
    $content = $content -replace 'STRIPE_SECRET_KEY = "sk_live_.*?"', 'STRIPE_SECRET_KEY = "${env.STRIPE_SECRET_KEY}"'
    $content = $content -replace 'TWILIO_AUTH_TOKEN = ".*?"', 'TWILIO_AUTH_TOKEN = "${env.TWILIO_AUTH_TOKEN}"'
    $content = $content -replace 'AWS_SECRET_ACCESS_KEY = ".*?"', 'AWS_SECRET_ACCESS_KEY = "${env.AWS_SECRET_ACCESS_KEY}"'
    $content = $content -replace 'JWT_SECRET = "jwt-secret-key.*?"', 'JWT_SECRET = "${env.JWT_SECRET}"'
    $content | Set-Content $javaFile -NoNewline
    git add $javaFile
    Write-Host "   Cleaned secrets from LegacyDatabaseConfig.java" -ForegroundColor Gray
}
git commit --amend --no-edit
$result = git rebase --continue 2>&1
if ($result -match "Stopped at (\w+)") {
    Write-Host "   ✓ Commit 3 done, moved to next" -ForegroundColor Green
}

# COMMIT 4: 53e48f4 - application-production.properties (CLEAN)
Write-Host "`n[4/7] Processing 53e48f4 - application-production.properties" -ForegroundColor Yellow
$propsFile = "src/main/resources/application-production.properties"
if (Test-Path $propsFile) {
    $content = Get-Content $propsFile -Raw
    $content = $content -replace 'spring\.datasource\.password=.*', 'spring.datasource.password=${DB_PASSWORD}'
    $content = $content -replace 'spring\.redis\.password=.*', 'spring.redis.password=${REDIS_PASSWORD}'
    $content = $content -replace 'stripe\.secret\.key=.*', 'stripe.secret.key=${STRIPE_SECRET_KEY}'
    $content = $content -replace 'twilio\.auth\.token=.*', 'twilio.auth.token=${TWILIO_AUTH_TOKEN}'
    $content = $content -replace 'aws\.secret\.access\.key=.*', 'aws.secret.access.key=${AWS_SECRET_ACCESS_KEY}'
    $content = $content -replace 'jwt\.secret=.*', 'jwt.secret=${JWT_SECRET}'
    $content = $content -replace 'spring\.mail\.password=.*', 'spring.mail.password=${MAIL_PASSWORD}'
    $content | Set-Content $propsFile -NoNewline
    git add $propsFile
    Write-Host "   Cleaned secrets from application-production.properties" -ForegroundColor Gray
}
git commit --amend --no-edit
$result = git rebase --continue 2>&1
if ($result -match "Stopped at (\w+)") {
    Write-Host "   ✓ Commit 4 done, moved to next" -ForegroundColor Green
}

# COMMIT 5: 19d687a - credentials.yml + production.properties (REMOVE BOTH)
Write-Host "`n[5/7] Processing 19d687a - credentials.yml + production.properties" -ForegroundColor Yellow
if (Test-Path "config/credentials.yml") {
    git rm config/credentials.yml
    Write-Host "   Removed credentials.yml" -ForegroundColor Gray
}
if (Test-Path "config/production.properties") {
    git rm config/production.properties
    Write-Host "   Removed production.properties" -ForegroundColor Gray
}
git commit --amend --no-edit --allow-empty
$result = git rebase --continue 2>&1
if ($result -match "Stopped at (\w+)") {
    Write-Host "   ✓ Commit 5 done, moved to next" -ForegroundColor Green
}

# COMMIT 6: a1e5732 - deploy-production.sh + .env.uat (REMOVE BOTH)
Write-Host "`n[6/7] Processing a1e5732 - deploy-production.sh + .env.uat" -ForegroundColor Yellow
if (Test-Path "scripts/deploy-production.sh") {
    git rm scripts/deploy-production.sh
    Write-Host "   Removed deploy-production.sh" -ForegroundColor Gray
}
if (Test-Path ".env.uat") {
    git rm .env.uat
    Write-Host "   Removed .env.uat" -ForegroundColor Gray
}
git commit --amend --no-edit --allow-empty
$result = git rebase --continue 2>&1
if ($result -match "Stopped at (\w+)") {
    Write-Host "   ✓ Commit 6 done, moved to next" -ForegroundColor Green
}

# COMMIT 7: 48eff88 - config/settings.py (REMOVE)
Write-Host "`n[7/7] Processing 48eff88 - config/settings.py" -ForegroundColor Yellow
if (Test-Path "config/settings.py") {
    git rm config/settings.py
    Write-Host "   Removed settings.py" -ForegroundColor Gray
}
git commit --amend --no-edit --allow-empty
Write-Host "   Final rebase continue (should complete all remaining commits)..." -ForegroundColor Gray
$result = git rebase --continue 2>&1

if ($result -match "Successfully rebased") {
    Write-Host "`n=== ✓ ALL 7 COMMITS PROCESSED SUCCESSFULLY ===" -ForegroundColor Green
    Write-Host "Rebase completed!" -ForegroundColor Green
} else {
    Write-Host "`nRebase status:" -ForegroundColor Yellow
    Write-Host $result
}
