from typing import Any
from django.conf import settings
from django.contrib.auth.models import AbstractUser
from django.db import models


class User(AbstractUser):
    phone = models.CharField(max_length=64, blank=True, null=True)
    position = models.CharField(max_length=64, blank=True, null=True)

    def __str__(self) -> str:
        return self.email


class BaseSoftDeleteManager(models.Manager):
    def get_queryset(self) -> models.QuerySet:
        return super().get_queryset().filter(is_active=True)


class Event(models.Model):
    name = models.CharField(max_length=128)
    description = models.CharField(max_length=256, blank=True, null=True)
    ees1 = models.BooleanField(default=False)
    ees2 = models.BooleanField(default=False)
    remarks = models.CharField(max_length=256, blank=True, null=True)
    staff_emails = models.ManyToManyField(User, related_name="user_event")
    visitor_emails = models.JSONField(default=None, null=True, blank=True)
    start = models.DateTimeField()
    end = models.DateTimeField()
    user = models.ForeignKey(
        User,
        on_delete=models.CASCADE,
    )
    is_active = models.BooleanField(default=True)

    def delete(
        self, using: Any = ..., keep_parents: bool = ...
    ) -> "tuple[int, dict[str, int]]":
        self.is_active = False
        self.save()

    def __str__(self) -> str:
        return f"{self.name} | {self.start} - {self.end}"


class ActiveEvent(Event):
    objects = BaseSoftDeleteManager()

    class Meta:
        proxy = True
