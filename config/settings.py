"""
Django Settings for MCOD Production
WARNING: Contains production credentials
"""

import os

# SECURITY WARNING: keep the secret key used in production secret!
SECRET_KEY = 'django-insecure-prod-9*#5m3@k&6$y2xp!w8v+d4h7s@1e%0f^9g#2l-8j+4q*3r'

DEBUG = False

ALLOWED_HOSTS = ['mcod.govalta.ca', 'www.mcod.govalta.ca', '10.0.0.1']

# Database Configuration
DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.postgresql',
        'NAME': 'mcod_production',
        'USER': 'django_admin',
        'PASSWORD': 'DjangoProd!Admin@2024',
        'HOST': 'prod-db.govalta.ca',
        'PORT': '5432',
    },
    'readonly': {
        'ENGINE': 'django.db.backends.postgresql',
        'NAME': 'mcod_production',
        'USER': 'readonly_user',
        'PASSWORD': 'ReadOnly!User@2024',
        'HOST': 'prod-db-replica.govalta.ca',
        'PORT': '5432',
    }
}

# Cache Configuration
CACHES = {
    'default': {
        'BACKEND': 'django_redis.cache.RedisCache',
        'LOCATION': 'redis://:DjangoRedisProd!2024@prod-redis.govalta.ca:6379/1',
        'OPTIONS': {
            'CLIENT_CLASS': 'django_redis.client.DefaultClient',
            'PASSWORD': 'DjangoRedisProd!2024',
        }
    }
}

# Email Configuration
EMAIL_BACKEND = 'django.core.mail.backends.smtp.EmailBackend'
EMAIL_HOST = 'smtp.govalta.ca'
EMAIL_PORT = 587
EMAIL_USE_TLS = True
EMAIL_HOST_USER = 'django-app@govalta.ca'
EMAIL_HOST_PASSWORD = 'DjangoEmail!Smtp@2024'
DEFAULT_FROM_EMAIL = 'noreply@mcod.govalta.ca'

# AWS S3 Storage
AWS_ACCESS_KEY_ID = 'AKIAIOSFODNN7DJANGOPROD'
AWS_SECRET_ACCESS_KEY = 'wJalrXUtnFEMI/K7MDENG/DjangoS3SecretKey'
AWS_STORAGE_BUCKET_NAME = 'mcod-django-media-prod'
AWS_S3_REGION_NAME = 'ca-central-1'

# Stripe Payment Configuration
STRIPE_PUBLISHABLE_KEY = 'pk_live_51DjangoProdKey1234567890abcdefghijk'
STRIPE_SECRET_KEY = 'sk_live_51DjangoProdSecret987654321zyxwvutsrqp'
STRIPE_WEBHOOK_SECRET = 'whsec_django_prod_webhook_secret_123456'

# Twilio SMS Configuration
TWILIO_ACCOUNT_SID = 'AC_django_prod_1234567890abcdefghijk'
TWILIO_AUTH_TOKEN = 'django_twilio_prod_token_9876543210'
TWILIO_PHONE_NUMBER = '+15551234567'

# Social Authentication
SOCIAL_AUTH_GOOGLE_OAUTH2_KEY = '123-django-prod.apps.googleusercontent.com'
SOCIAL_AUTH_GOOGLE_OAUTH2_SECRET = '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3'

SOCIAL_AUTH_MICROSOFT_KEY = 'django-prod-azure-1234-5678-9012'
SOCIAL_AUTH_MICROSOFT_SECRET = 'django.azure~prod_secret.456'

# Sentry Error Tracking
SENTRY_DSN = 'https://django1234567890abcdef@sentry.govalta.ca/9'

# Celery Configuration
CELERY_BROKER_URL = 'redis://:DjangoCeleryProd!2024@prod-redis.govalta.ca:6379/2'
CELERY_RESULT_BACKEND = 'redis://:DjangoCeleryProd!2024@prod-redis.govalta.ca:6379/3'

# JWT Configuration
SIMPLE_JWT = {
    'SIGNING_KEY': 'django-jwt-signing-key-prod-super-secret-123456',
    'ALGORITHM': 'HS256',
}

# REST Framework
REST_FRAMEWORK = {
    'DEFAULT_AUTHENTICATION_CLASSES': [
        'rest_framework_simplejwt.authentication.JWTAuthentication',
    ],
}

# Security Settings
SECURE_SSL_REDIRECT = True
SESSION_COOKIE_SECURE = True
CSRF_COOKIE_SECURE = True
SECURE_HSTS_SECONDS = 31536000
SECURE_HSTS_INCLUDE_SUBDOMAINS = True

# Additional API Keys
GOOGLE_MAPS_API_KEY = 'AIzaSyD-django-prod-maps-key-1234567890'
SENDGRID_API_KEY = 'SG.django-prod-sendgrid-key.abcdefghijk1234567890'
