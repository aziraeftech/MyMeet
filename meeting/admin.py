from django.contrib import admin
from django.contrib.auth.admin import UserAdmin
from meeting.models import Users


class UserAdmin(UserAdmin):
    pass


admin.site.register(Users, UserAdmin)
