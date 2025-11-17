from django import forms
from django.contrib.auth.decorators import login_required
from django.core.mail import send_mail
from django.http import (
    HttpRequest,
    HttpResponseBadRequest,
    HttpResponseForbidden,
    JsonResponse,
)
from django.core.exceptions import PermissionDenied, ValidationError
from django.shortcuts import render, redirect
from meeting.forms import EventForm, RegisterForm
from meeting.models import ActiveEvent, Event, User
from django.contrib.auth.base_user import AbstractBaseUser
import json


# @login_required
# def add_event(request):
# if request.method == "POST":
#     if upsert_event_instance(request):
#         return redirect("home")

# else:
#     form = EventForm()

# return render(
#     request,
#     "add_event.html",
#     {
#         "users": [
#             {"email": user.email, "id": user.pk} for user in User.objects.all()
#         ],
#         "form": form,
#     },
# )


@login_required
def get_events(request):
    events = []

    for event in ActiveEvent.objects.all():
        events.append(
            {
                "id": event.id,
                "title": event.name,
                "description": event.description,
                "ees1": event.ees1,
                "ees2": event.ees2,
                "start": event.start,
                "end": event.end,
                "remarks": event.remarks,
                "staff_emails": [str(user.pk) for user in event.staff_emails.all()],
                "visitor_emails": event.visitor_emails,
                "owner_id": event.user.pk,
            }
        )

    return JsonResponse(events, safe=False)


@login_required
def home(request):
    alert = None

    context = {
        "alert": alert,
        "user": request.user,
        "form": EventForm,
    }

    return render(request, "index.html", context)


def register(request):
    if request.method == "POST":
        form = RegisterForm(request.POST)

        if form.is_valid():
            form.save()
            return redirect("home")

    else:rm = RegisterForm()

    return render(request, "registration/register.html", {"form": form})


@login_required
def remove_event(request):
    data = request.GET.copy()
    event = ActiveEvent.objects.get(id=data.get("id"))
    event_user: AbstractBaseUser = event.user
    request_user = request.user
    if event_user.pk is request_user.pk:
        event.delete()
        send_notifications("Meeting cancelled", event)
    return JsonResponse({})


def send_notifications(message, event):
    ees1 = "EES Meeting Room Level 27"
    ees2 = "EES Meeting Room Level 23"
    venue = ees1 if event.ees1 else "", ees2 if event.ees2 else ""
    emails = [staff.email for staff in event.staff_emails.all()]
    emails += event.visitor_emails or []

    send_mail(
        message,
        f"Name: {event.name}\nDescription: {event.description}\nVenue: {venue}\nStart: {event.start}\nEnd: {event.end}\nRemarks: {event.remarks}\n",
        "admin@meetings.com",
        emails,
    )


@login_required
def update_event(request: HttpRequest):
    try:
        if upsert_event_instance(request):
            return JsonResponse({"statusText": "Meeting details updated."})
    except PermissionDenied as e:
        return HttpResponseForbidden()
    except ValidationError as e:
        return HttpResponseBadRequest(e.error_list)


def upsert_event_instance(request: HttpRequest):
    try:
        data = json.loads(request.body)
    except json.JSONDecodeError:
        data = request.POST.copy()

    try:
        event = ActiveEvent.objects.get(id=data.get("id", None))
        event_user: AbstractBaseUser = event.user
    except Event.DoesNotExist:
        event = None
        event_user = User()

    request_user = request.user
    if event and event_user.pk is not request_user.pk:
        raise PermissionDenied("Permission denied.")

    if not isinstance(data["staff_emails"], list):
        data["staff_emails"] = data["staff_emails"].split(",")
    if isinstance(data["visitor_emails"], str) and data["visitor_emails"]:
        data["visitor_emails"] = data["visitor_emails"].split(",")
    else:
        data["visitor_emails"] = []

    event_form = EventForm(data, instance=event)
    if event_form.is_valid():
        event = event_form.save(commit=False)
        if not event.user_id:
            event.user = request_user
        event.save()
        event_form.save_m2m()
        send_notifications("Meeting updated", event)
        return True
    err = ValidationError(
        ";".join([f"{k}:{v}" for k, v in event_form.errors.items()]),
        code="invalid_data",
    )
    err.update_error_dict(event_form.errors)
    raise err
