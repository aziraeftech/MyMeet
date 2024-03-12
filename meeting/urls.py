from django.urls import path
from meeting import views

urlpatterns = [
    path("", views.home, name="home"),
    path("add_event/", views.update_event, name="add_event"),
    path("get_events/", views.get_events, name="get_events"),
    path("register/", views.register, name="register"),
    path("remove_event/", views.remove_event, name="remove_event"),
    path("update_event/", views.update_event, name="update_event"),
]
