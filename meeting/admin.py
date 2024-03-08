from django.contrib import admin
from django.contrib.auth.admin import UserAdmin
from meeting.models import User, Event


class UserAdmin(UserAdmin):
    pass


class EventAdmin(admin.ModelAdmin):
    pass


admin.site.register(User, UserAdmin)
admin.site.register(Event, EventAdmin)
