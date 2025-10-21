
from django import forms
from django.core.exceptions import ValidationError
from django.forms.widgets import ClearableFileInput, SelectMultiple
import random
from .models import Book, Author,Country
from django.contrib.auth.forms import UserCreationForm
from .models import CustomUser

class CustomUserCreationForm(UserCreationForm):
    class Meta(UserCreationForm.Meta):
        model = CustomUser
        fields = ("username", "email")  

class AuthorForm(forms.ModelForm):
    class Meta:
        model=Author
        fields = ["first_name", "last_name" , "country"]
        widgets = {
            "first_name" : forms.TextInput(attrs={"class" : "form-control"}),
            "last_name" : forms.TextInput(attrs={"class" : "form-control"}),
            "country" : forms.Select(attrs={"class" : "form-select"}),

        }
        labels = {
            "first_name": "Prenume",
            "last_name": "Nume",
            "country": "Țara",
        }
class BookForm(forms.ModelForm):
    FILMED_CHOICES = (
    ('', 'Alege...'),
    ('da', 'Da'),
    ('nu', 'Nu'),
    )
    
    new_author_first_name = forms.CharField(required=False, max_length=100, label="Prenume Autor Nou")
    new_author_last_name = forms.CharField(required=False, max_length=100, label="Nume autor nou")
    new_author_country = forms.ModelChoiceField(queryset=Country.objects.all(),required=False,label="Țara autor nou")
    filmed = forms.ChoiceField(choices=FILMED_CHOICES, required=True, label="Există film?")
    movie_title = forms.CharField(required=False, label="Titlu film")
    authors = forms.ModelMultipleChoiceField(
        queryset=Author.objects.all(),
        widget=forms.SelectMultiple(attrs={"class": "form-select", "size": 6}),  
        required=False,
        label="Alege autori"
    )
    class Meta:
        model= Book
        fields = ["title",  "genre", "cover_image", "filmed", "movie_title", "authors",]
        widgets = {
            "title" : forms.TextInput(attrs={"class" : "form-control"}),
            "authors": SelectMultiple(attrs={"class": "form-select", "size": 6}),
            "genre": forms.Select(attrs={"class": "form-select"}),
            "cover_image": ClearableFileInput(attrs={"class": "form-control"}),
            "filmed": forms.Select(attrs={"class": "form-select"}),
            "movie_title": forms.TextInput(attrs={"class": "form-control"}),
        }
        labels = {
        "title": "Titlu",
        "genre": "Gen",
        "cover_image": "Copertă",
        "filmed": "Există film?",
        "movie_title": "Titlu film",
        "authors": "Alege autori",
        }
    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)

        self.fields["authors"].required = False

    def clean(self):
        cleaned_data = super().clean()
        filmed = cleaned_data.get("filmed")
        movie_title = cleaned_data.get("movie_title")
        
        if filmed == 'da' and not movie_title:
            raise ValidationError({"movie_title": "Dacă 'Există film?' este 'Da', trebuie să completezi 'Titlu film'."})
        
        authors = cleaned_data.get("authors")
        new_first = cleaned_data.get("new_author_first_name")
        new_last = cleaned_data.get("new_author_last_name")
        new_country = cleaned_data.get("new_author_country")
       
        if (not authors or len(authors) == 0) and not (new_first and new_last and new_country):
            raise ValidationError("Trebuie să selectezi cel puțin un autor sau să adaugi unul nou.")
        return cleaned_data

    def save(self, commit=True):
        book = super().save(commit=False)
        if commit:
            book.save()
        authors = list(self.cleaned_data.get("authors") or [])
        new_first = self.cleaned_data.get("new_author_first_name")
        new_last = self.cleaned_data.get("new_author_last_name")
        new_country = self.cleaned_data.get("new_author_country")
        if new_first and new_last and new_country:
            new_author, created = Author.objects.get_or_create(
                first_name=new_first,
                last_name=new_last,
                country=new_country
            )
            authors.append(new_author)

        if commit:
            book.authors.set(authors)
            book.save()
        return book