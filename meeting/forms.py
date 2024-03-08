import json
from typing import Any
from bootstrap_datepicker_plus.widgets import DateTimePickerInput
from django import forms
from django.contrib.auth.forms import UserCreationForm
from meeting.models import Event, User
from meeting.widgets import ChoicesJsTextInput, ChoicesJsSelectInput


class EventForm(forms.ModelForm):
    class Meta:
        model = Event

        fields = [
            "name",
            "description",
            "ees1",
            "ees2",
            "start",
            "end",
            "remarks",
            "staff_emails",
            "visitor_emails",
        ]

        labels = {
            "ees1": "Venue 1: EES Meeting Room Level 27",
            "ees2": "Venue 2: EES Meeting Room Level 23",
        }

        widgets = {
            "end": DateTimePickerInput(),
            "staff_emails": ChoicesJsSelectInput(
                attrs={"multiple": ""},
            ),
            "start": DateTimePickerInput(),
            "visitor_emails": ChoicesJsTextInput(),
        }


class RegisterForm(UserCreationForm):
    class Meta:
        model = User
        fields = [
            "first_name",
            "last_name",
            "username",
            "email",
            "password1",
            "password2",
            "position",
            "phone",
        ]
