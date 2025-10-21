from django.urls import path
from .views import SignUpView
from . import views
from .views import CustomLoginView

urlpatterns = [
    path("signup/", SignUpView.as_view(), name="signup"),
    path("logout/", views.logout_view, name="logout"),
    path('login/', CustomLoginView.as_view(), name='login'),
    path("authors/", views.author_list, name="author_list"),
    path("authors/create/", views.author_create, name="author_create"),
    path("authors/<int:pk>/", views.author_details, name="author_details"),
    path("authors/<int:pk>/update/", views.author_update, name="author_update"),
    path("authors/<int:pk>/delete/", views.author_delete, name="author_delete"),
    path("books/", views.books_list, name="books_list"),
    path("books/create/", views.book_create, name="book_create"),   
    path("books/<int:pk>/update/", views.book_update, name="book_update"),
    path("books/<int:pk>/delete/", views.book_delete, name="book_delete"),
    path("logs/", views.logs_view, name="logs"),
    path("statistics/", views.statistics_view, name="statistics"),
    path("statistics/export/<str:filetype>/", views.export_statistics, name="export_statistics"),
]
