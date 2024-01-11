from django.conf import settings
from django.contrib.auth.models import AbstractUser
from django.db import models


class Events(models.Model):
    name = models.CharField(max_length=128)
    description = models.CharField(max_length=256, blank=True, null=True)
    ees1 = models.BooleanField(default=False)
    ees2 = models.BooleanField(default=False)
    remarks = models.CharField(max_length=256, blank=True, null=True)
    staff_emails = models.CharField(max_length=512, default='[]')
    start = models.DateTimeField()
    end = models.DateTimeField()
    user = models.ForeignKey(
        settings.AUTH_USER_MODEL,
        on_delete=models.CASCADE,
    )


class Users(AbstractUser):
    phone = models.CharField(max_length=64, blank=True, null=True)
    position = models.CharField(max_length=64, blank=True, null=True)
