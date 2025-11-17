from functools import reduce
import json
from typing import Any
from bootstrap_datepicker_plus.widgets import DateTimePickerInput
from django import forms
from django.db.models import Q
from django.contrib.auth.forms import UserCreationForm
from meeting.models import ActiveEvent, Event, User
from meeting.widgets import ChoicesJsTextInput, ChoicesJsSelectInput


class EventForm(forms.ModelForm):
    def clean(self) -> "dict[str, Any]":
        data = super().clean()

        qs = ActiveEvent.objects.filter()

        if self.data.get("id"):
            qs = qs.exclude(pk=self.data.get("id"))

        ees_list = []
        if self.cleaned_data.get("ees1"):
            ees_list.append(Q(ees1=True))
        if self.cleaned_data.get("ees2"):
            ees_list.append(Q(ees2=True))
        qs = qs.filter(reduce(lambda p, c: p | c, ees_list))

        qs = qs.filter(
            start__lte=self.cleaned_data.get("end"),
            end__gte=self.cleaned_data.get("start"),
        )

        if qs.exists():
            raise forms.ValidationError("Clashing with another booking.", code="clash")

        return data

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
