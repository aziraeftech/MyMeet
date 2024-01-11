from django.contrib.auth.decorators import login_required
from django.core.mail import send_mail
from django.http import JsonResponse
from django.shortcuts import render, redirect
from meeting.forms import EventForm, RegisterForm
from meeting.models import Events, Users
import json


@login_required
def add_event(request):
    if request.method == 'POST':
        form = EventForm(request.POST)

        if form.is_valid():
            form = form.save(commit=False)
            form.user = request.user
            form.save()
            emails = json.loads(form.staff_emails)
            send_notifications('Meeting added', form, emails)
            return redirect('home')

    else:
        form = EventForm()

    return render(request, 'add_event.html', {
        'emails': Users.objects.values_list('email', flat=True),
        'form': form,
    })


@login_required
def get_events(request):
    events = []

    for event in Events.objects.all():
        events.append({
            'id': event.id,
            'title': event.name,
            'description': event.description,
            'ees1': event.ees1,
            'ees2': event.ees2,
            'start': event.start,
            'end': event.end,
            'remarks': event.remarks,
            'staff_emails': event.staff_emails,
        })

    return JsonResponse(events, safe=False)


@login_required
def home(request):
    alert = None

    if request.method == 'POST':
        alert = 'Meeting details updated'
        event = Events.objects.get(id=request.POST['id'])
        event.description = request.POST['description']
        event.name = request.POST['name']
        event.remarks = request.POST['remarks']
        event.ees1 = request.POST.get('ees1', False)
        event.ees2 = request.POST.get('ees2', False)
        event.save()

    return render(request, 'index.html', {'alert': alert})


def register(request):
    if request.method == 'POST':
        form = RegisterForm(request.POST)

        if form.is_valid():
            form.save()
            return redirect('home')

    else:
        form = RegisterForm()

    return render(request, 'registration/register.html', {'form': form})


@login_required
def remove_event(request):
    event = Events.objects.get(id=request.GET['id'])
    event.delete()
    emails = json.loads(event.staff_emails)
    send_notifications('Meeting cancelled', event, emails)
    return JsonResponse({})


def send_notifications(message, event, emails):
    ees1 = 'EES Meeting Room Level 27'
    ees2 = 'EES Meeting Room Level 23'
    venue = ees1 if event.ees1 else '', ees2 if event.ees2 else ''

    send_mail(
        message,
        f'Name: {event.name}\nDescription: {event.description}\nVenue: {venue}\nStart: {event.start}\nEnd: {event.end}\nRemarks: {event.remarks}\n',
        'admin@meetings.com',
        emails,
    )


@login_required
def update_event(request):
    event = Events.objects.get(id=request.GET['id'])
    event.end = request.GET['end']
    event.name = request.GET['title']
    event.start = request.GET['start']
    event.save()
    emails = json.loads(event.staff_emails)
    send_notifications('Meeting updated', event, emails)
    return JsonResponse({})
