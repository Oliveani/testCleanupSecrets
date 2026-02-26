# Secret Cleanup Test Repository Guide

## Purpose
This repository contains intentionally committed secrets across multiple file types to practice Git history cleanup procedures.

## ⚠️ WARNING
**ALL CREDENTIALS IN THIS REPOSITORY ARE DUMMY/FAKE VALUES FOR TESTING ONLY**
- Do NOT use any of these credentials in real systems
- This repository is for practicing secret removal from Git history
- All passwords, API keys, and tokens are fictional

## Repository Structure

### Clean Commits
1. **Initial Commit** - Clean Spring Boot Hello World application
   - Files: Basic Spring Boot structure
   - Contains: No secrets

### Commits with Secrets

2. **config/database-config.json**
   - Format: JSON configuration file
   - Secrets: Database passwords, Redis password, Stripe API keys, Twilio credentials, AWS access keys, JWT secret

3. **.env.production**
   - Format: Environment variable file
   - Secrets: Comprehensive production credentials including DB, Redis, API keys (Stripe, Twilio, AWS, SendGrid), OAuth2 secrets, SMTP passwords

4. **src/main/java/com/example/hellospringboot/config/LegacyDatabaseConfig.java**
   - Format: Java source code
   - Secrets: Hardcoded database passwords, API keys, JWT secrets in Java constants

5. **src/main/resources/application-production.properties**
   - Format: Spring Boot properties file
   - Secrets: Database credentials, Redis password, API keys, SMTP credentials, OAuth2 secrets, JWT signing keys

6. **config/credentials.yml + config/production.properties**
   - Format: YAML and Java properties
   - Secrets: Multi-service credentials including database clusters, Redis, payment gateways, monitoring services, OAuth2 configurations

7. **scripts/deploy-production.sh + .env.uat**
   - Format: Bash script and UAT environment file
   - Secrets: Deployment credentials (DB migration admin, AWS deployment keys, Docker registry password, Kubernetes token, Redis URL, SMTP password) plus UAT testing credentials

8. **config/settings.py**
   - Format: Python Django settings
   - Secrets: Django SECRET_KEY, database passwords, Redis password, email SMTP credentials, AWS S3 keys, Stripe keys, Twilio config, social auth keys, Sentry DSN, Celery broker URL, JWT signing key

## Secret Types Included

### Database Credentials
- PostgreSQL admin passwords
- Read-only user passwords
- Connection strings with embedded credentials
- Migration admin credentials

### API Keys & Tokens
- **Payment**: Stripe (publishable, secret, webhook keys)
- **SMS**: Twilio (SID, auth token)
- **Email**: SendGrid API keys, SMTP passwords
- **Cloud**: AWS (access key ID, secret access key)
- **Monitoring**: Datadog, New Relic, Sentry DSN
- **Maps**: Google Maps API key

### Authentication Secrets
- JWT signing keys
- Encryption keys (AES-256)
- OAuth2 client IDs and secrets (Google, Microsoft/Azure)
- Session secrets
- Django SECRET_KEY

### Infrastructure Credentials
- Redis passwords
- RabbitMQ credentials
- Docker registry username/password
- Kubernetes cluster tokens
- FTP credentials
- Elasticsearch passwords

### Misc Secrets
- GitHub personal access tokens
- Slack webhook URLs
- SSL keystore passwords

## File Types with Secrets
- `.json` - JSON configuration
- `.env` - Environment files (.env.production, .env.uat)
- `.java` - Java source code
- `.properties` - Spring Boot application properties
- `.yml` / `.yaml` - YAML configuration
- `.sh` - Shell scripts
- `.py` - Python Django settings

## Cleanup Procedures

### Option 1: BFG Repo-Cleaner
```bash
# Download BFG Repo-Cleaner
# https://rtyley.github.io/bfg-repo-cleaner/

# Clone a fresh copy
git clone --mirror https://github.com/Oliveani/Oliveani.git

# Remove files containing secrets
java -jar bfg.jar --delete-files database-config.json Oliveani.git
java -jar bfg.jar --delete-files .env.production Oliveani.git
java -jar bfg.jar --delete-files .env.uat Oliveani.git
java -jar bfg.jar --delete-files LegacyDatabaseConfig.java Oliveani.git
java -jar bfg.jar --delete-files application-production.properties Oliveani.git
java -jar bfg.jar --delete-files credentials.yml Oliveani.git
java -jar bfg.jar --delete-files production.properties Oliveani.git
java -jar bfg.jar --delete-files deploy-production.sh Oliveani.git
java -jar bfg.jar --delete-files settings.py Oliveani.git

# Clean up repository
cd Oliveani.git
git reflog expire --expire=now --all
git gc --prune=now --aggressive

# Push cleaned history (requires force push)
git push --force
```

### Option 2: git-filter-repo
```bash
# Install git-filter-repo
# pip install git-filter-repo

# Clone repository
git clone https://github.com/Oliveani/Oliveani.git
cd Oliveani

# Remove specific files from history
git filter-repo --path config/database-config.json --invert-paths
git filter-repo --path .env.production --invert-paths
git filter-repo --path .env.uat --invert-paths
git filter-repo --path src/main/java/com/example/hellospringboot/config/LegacyDatabaseConfig.java --invert-paths
git filter-repo --path src/main/resources/application-production.properties --invert-paths
git filter-repo --path config/credentials.yml --invert-paths
git filter-repo --path config/production.properties --invert-paths
git filter-repo --path scripts/deploy-production.sh --invert-paths
git filter-repo --path config/settings.py --invert-paths

# Force push cleaned history
git push origin --force --all
```

### Option 3: Manual git filter-branch (Legacy)
```bash
# Filter out specific files
git filter-branch --force --index-filter \
  "git rm --cached --ignore-unmatch config/database-config.json .env.production .env.uat \
   src/main/java/com/example/hellospringboot/config/LegacyDatabaseConfig.java \
   src/main/resources/application-production.properties config/credentials.yml \
   config/production.properties scripts/deploy-production.sh config/settings.py" \
  --prune-empty --tag-name-filter cat -- --all

# Clean up
git reflog expire --expire=now --all
git gc --prune=now --aggressive

# Force push
git push origin --force --all
```

## Verification Steps

### Before Cleanup
```bash
# Check Git history for secrets
git log --all --full-history -- "config/database-config.json"
git log --all --full-history -- ".env.production"

# Search for password strings in history
git log -S "password" --all
git log -S "AWS_ACCESS_KEY" --all
```

### After Cleanup
```bash
# Verify files are removed from history
git log --all --full-history -- "config/database-config.json"  # Should return nothing

# Clone fresh and verify
git clone https://github.com/Oliveani/Oliveani.git fresh-clone
cd fresh-clone
find . -name "*.env"  # Should not find .env.production or .env.uat
find . -name "database-config.json"  # Should not find file
```

## GitHub Secret Scanning

After pushing, GitHub Advanced Security will scan for secrets:
- Check the **Security** tab → **Secret scanning alerts**
- Review detected patterns
- Verify cleanup removed secret detections

## Learning Objectives

1. Practice identifying commits containing secrets
2. Use `git log` to track file history
3. Apply BFG Repo-Cleaner or git-filter-repo tools
4. Understand force push implications
5. Verify complete removal from Git history
6. Learn GitHub secret scanning capabilities

## Notes

- **Force push required**: Rewriting history requires `git push --force`
- **Coordinate with team**: Force push affects all repository users
- **Backup first**: Always backup before history rewrite
- **Invalidate real secrets**: If real secrets were committed, rotate them immediately
- **Repository size**: History cleanup may significantly reduce repository size

## Commit SHA References

After pushing to GitHub, document commit SHAs here for reference:
- Initial commit: TBD
- database-config.json: TBD
- .env.production: TBD
- LegacyDatabaseConfig.java: TBD
- application-production.properties: TBD
- credentials.yml + production.properties: TBD
- deploy-production.sh + .env.uat: TBD
- settings.py: TBD
- This guide: TBD

---
**Created for educational purposes - practicing Git history cleanup procedures**
