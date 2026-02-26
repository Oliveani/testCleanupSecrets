package com.govalta.helloworld.config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * Legacy database configuration with hardcoded credentials
 * TODO: Migrate to use environment variables
 */
public class LegacyDatabaseConfig {
    
    // PRODUCTION DATABASE CREDENTIALS - DO NOT COMMIT!
    private static final String DB_URL = "jdbc:postgresql://prod-db.govalta.ca:5432/mcod_prod";
    private static final String DB_USERNAME = "postgres_admin";
    private static final String DB_PASSWORD = "PostgreSQL!Admin#2024";
    
    // Backup database credentials
    private static final String BACKUP_DB_URL = "jdbc:postgresql://backup-db.govalta.ca:5432/mcod_backup";
    private static final String BACKUP_USERNAME = "backup_user";
    private static final String BACKUP_PASSWORD = "Backup!Pass@2024";
    
    // Redis connection
    private static final String REDIS_HOST = "prod-redis.govalta.ca";
    private static final int REDIS_PORT = 6379;
    private static final String REDIS_PASSWORD = "Redis#Prod!Pass123";
    
    // API Keys and Secrets
    private static final String API_KEY = "sk_live_abcd1234efgh5678ijkl9012mnop3456";
    private static final String API_SECRET = "secret_key_1234567890abcdefghijklmnop";
    private static final String ENCRYPTION_KEY = "AES256_ENCRYPTION_KEY_32_BYTES!";
    
    // OAuth Credentials
    private static final String OAUTH_CLIENT_ID = "govalta-prod-client-12345";
    private static final String OAUTH_CLIENT_SECRET = "oauth_secret_abcdef123456ghijklmn";
    
    // FTP Configuration
    private static final String FTP_SERVER = "ftp.govalta.ca";
    private static final String FTP_USER = "mcod_ftp";
    private static final String FTP_PASS = "FtpMcod!2024#Secure";
    
    public Connection getConnection() throws SQLException {
        return DriverManager.getConnection(DB_URL, DB_USERNAME, DB_PASSWORD);
    }
    
    public Connection getBackupConnection() throws SQLException {
        return DriverManager.getConnection(BACKUP_DB_URL, BACKUP_USERNAME, BACKUP_PASSWORD);
    }
    
    public String getApiKey() {
        return API_KEY;
    }
    
    public String getApiSecret() {
        return API_SECRET;
    }
    
    public String getRedisPassword() {
        return REDIS_PASSWORD;
    }
    
    public String getEncryptionKey() {
        return ENCRYPTION_KEY;
    }
}
