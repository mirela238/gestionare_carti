from django.db import models
from django.contrib.auth.models import AbstractUser
import random
from django_project import settings

class CustomUser(AbstractUser):
    ROLE_CHOICES = [
        ("basic", "Basic User"),
        ("admin", "Administrator"),
        ("auditor", "Auditor"),
    ]
    role = models.CharField(max_length=10, choices=ROLE_CHOICES, default="basic")
    def __str__(self):
        return f"{self.username} ({self.role})"

class Genre(models.Model):
    id = models.AutoField(primary_key=True)
    name = models.CharField(max_length=50, unique=True)
    def __str__(self):
        return self.name

class Country(models.Model):
    id = models.AutoField(primary_key=True)
    name = models.CharField(max_length=100, unique=True)
    isbn_code = models.CharField(max_length=3, unique=True)
    def __str__(self):
        return f"{self.name} ({self.isbn_code})"

class Author(models.Model):
    id = models.AutoField(primary_key=True)
    first_name = models.CharField(max_length=100)
    last_name = models.CharField(max_length=100)
    country = models.ForeignKey(Country, on_delete=models.PROTECT, related_name="authors")
    def __str__(self):
        return f"{self.first_name} {self.last_name} ({self.country.name})"

class Book(models.Model):

    FILMED_CHOICES = (
        ('da', 'Da'),
        ('nu', 'Nu'),
    )

    id = models.AutoField(primary_key=True)
    title = models.CharField(max_length=200)
    authors = models.ManyToManyField(Author, related_name="books", blank=True)
    genre = models.ForeignKey(Genre, on_delete=models.PROTECT, related_name="books")
    cover_image = models.ImageField(upload_to="covers/")
    filmed = models.CharField(max_length=2, choices=FILMED_CHOICES, default='nu')
    movie_title = models.CharField(max_length=200, blank=True, null=True)
    isbn = models.CharField(max_length=13, unique=True, editable=False)

class ActionLog(models.Model):
    ACTION_CHOICES = [
        ("login", "Conectare"),
        ("logout", "Deconectare"),
        ("search", "Cautare"),
        ("add", "Adaugare"),
        ("update", "Actualizare"),
        ("delete", "Stergere"),
        ("view", "Vizualizare")
    ]
    user = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.CASCADE)
    action_type = models.CharField(max_length=20, choices=ACTION_CHOICES, default='search')
    timestamp = models.DateTimeField(auto_now_add=True)
    details = models.TextField(default="")

    def __str__(self):
        return f"{self.user} - {self.action_type} at {self.timestamp}"
