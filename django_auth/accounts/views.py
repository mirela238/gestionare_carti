from urllib import request
from django.shortcuts import render, redirect, get_object_or_404
import random
from django.contrib.auth import login, logout
from .forms import CustomUserCreationForm
from django.urls import reverse_lazy
from django.views.generic import CreateView
from .models import Book , Author, Genre, Country
from .forms import AuthorForm , BookForm
from functools import wraps
from django.http import HttpResponseForbidden
from django.contrib.auth.decorators import login_required
from django.db.models import Q, Count
from .models import ActionLog
from django.contrib.auth.views import LoginView 
from django.http import HttpResponse
from openpyxl import Workbook

def role_required(allowed_roles):
    def decorator(view_func):
        @wraps(view_func)
        def _wrapped_view(request, *args, **kwargs):
            if not request.user.is_authenticated:
                return redirect("login")
            if request.user.role not in allowed_roles:
                return HttpResponseForbidden("Nu ai permisiunea sa accesezi aceasta pagină.")
            return view_func(request, *args, **kwargs)
        return _wrapped_view
    return decorator

def home(request):
    return render(request,  "home.html")

class CustomLoginView(LoginView):
    def form_valid(self, form):
        response = super().form_valid(form)
        user = self.request.user
        log_action(user, "login", f"Utilizatorul {user.username} s-a autentificat")
        return response

def logout_view(request):
    if request.user.is_authenticated:
        log_action(request.user, 'logout', f"Utilizatorul {request.user.username} s-a deconectat")
    logout(request)
    return redirect("login")

def signup(request):
    if request.method == "POST":
        form = CustomUserCreationForm(request.POST)
        if form.is_valid():
            user = form.save()
            login(request, user)
            return redirect("home")
    else:
        form = CustomUserCreationForm()
    return render(request, "registration/signup.html", {"form": form})

class SignUpView(CreateView):
    form_class =  CustomUserCreationForm
    success_url = reverse_lazy("login")
    template_name = "registration/signup.html"

@login_required
def author_list (request):
    query = request.GET.get("q", "")
    authors = Author.objects.all()
    if query:
        authors = authors.filter(
            Q(country__name__icontains=query) |
            Q(first_name__icontains=query) | 
            Q(first_name__icontains=query) 
        )
        log_action(request.user, 'search' ,f"A căutat autori după naționalitate: '{query}'")
    return render(request, "author_list.html", {"authors": authors, "query": query})

@role_required(["admin"])
def author_create(request):
    if request.method == "POST":
        form = AuthorForm(request.POST)
        if form.is_valid():
            authors = form.save()
            log_action(request.user, 'add ',f"A adăugat autorul {authors.first_name} {authors.last_name}")
            return redirect("author_list")
    else:
        form = AuthorForm()
    return render(request, "author_form.html", {"form": form})    

@login_required
def author_details(request, pk):
    author= get_object_or_404(Author, pk=pk)
    log_action(request.user, 'view', f"A vazut autorul {author.first_name} {author.last_name}")
    return render(request, "author_details.html", {"author" : author})

@role_required(["admin"])
def author_update(request, pk):
    author = get_object_or_404(Author, pk=pk)
    if request.method == "POST":
        form = AuthorForm(request.POST, instance= author)
        if form.is_valid():
            authors = form.save()
            log_action(request.user, "update", f"A modificat autorul {authors.first_name} {authors.last_name}")
            return redirect("author_list")
    else:
        form = AuthorForm(instance=author)
    return render(request, "author_form.html", {"form" : form})

@role_required(["admin"])
def author_delete(request, pk):
    author = get_object_or_404(Author, pk= pk)
    if request.method == "POST":
        log_action(request.user, "delete", f"A sters autorul {author.first_name} {author.last_name}")
        books = author.books.all()
        for book in books:
            log_action(request.user, "delete", f"A sters cartea {book.title} {book.isbn}")
            book.delete()
        author.delete()
        return redirect ("author_list")
    return render(request, "authors_delete.html", {"author" : author})

@login_required
def books_list(request):
    query = request.GET.get("q", "")
    books = Book.objects.all()

    if query:
        books = books.filter(
            Q(title__icontains=query) |
            Q(authors__first_name__icontains=query) |
            Q(authors__last_name__icontains=query) |
            Q(isbn__icontains=query)
        ).distinct() 
        log_action(request.user, "search", f"A căutat în cărți: '{query}'" )
        
    return render(request, "books_list.html", {"books": books, "query": query})

@role_required(["admin"])
def book_create(request):
    if request.method == 'POST':
        form = BookForm(request.POST, request.FILES)
        if form.is_valid():
            book = form.save(commit=False)
            authors = list(form.cleaned_data.get("authors"))
            new_first = form.cleaned_data.get("new_author_first_name")
            new_last = form.cleaned_data.get("new_author_last_name")
            new_country = form.cleaned_data.get("new_author_country")
            if new_first and new_last and new_country:
                new_author, created = Author.objects.get_or_create(
                    first_name=new_first,
                    last_name=new_last,
                    country=new_country
                )
                authors.append(new_author)

            while True:
                prefix = random.choice(["978", "979"])
                country_code = authors[0].country.isbn_code
                publisher_code = str(random.randint(0, 999999)).zfill(6)
                core = prefix + country_code + publisher_code
                total = sum(int(d) for d in core)
                check_digit = str(total % 13)[0]
                isbn_candidate = core + check_digit
                if not Book.objects.filter(isbn=isbn_candidate).exists():
                    book.isbn = isbn_candidate
                    break
            book.save()
            book.authors.set(authors)
            book.save()
            log_action(request.user,'add', f"A adăugat cartea {book.title} (ISBN: {book.isbn})")
            return redirect("books_list")
    else:
        form = BookForm()
    return render(request, "book_form.html", {"form": form, "title": "Adaugă carte"})

@role_required(["admin"])
def book_update(request,pk):
    book= get_object_or_404(Book,pk=pk)
    if request.method == "POST":
        form = BookForm(request.POST, request.FILES, instance=book)
        if form.is_valid():
            form.save()
            log_action(request.user, "update", f"A modificat cartea {book.title} {book.isbn}")
            return redirect("books_list")
    else:
        form = BookForm(instance=book)
    return render(request, "book_form.html", {"form" : form})

@role_required(["admin"])
def book_delete(request, pk):
    book = get_object_or_404(Book, pk= pk)
    if request.method == "POST":
        log_action(request.user, "delete", f"A sters cartea {book.title} {book.isbn}")
        book.delete()
        return redirect ("books_list")
        
    return render(request, "book_delete.html", {"book" : book})

@role_required(["admin"])
def statistics_view(request):
    genres = Genre.objects.all()
    genre_labels = [g.name for g in genres]
    genre_data = [g.books.count() for g in genres]

    countries = Country.objects.all()
    country_labels = [c.name for c in countries]
    country_data = [c.authors.count() for c in countries]

    authors = Author.objects.all()
    books = Book.objects.annotate(author_count=Count("authors"))
    author_labels = []
    solo_data = []
    co_data = []
    for author in authors:
        solo = books.filter(authors=author, author_count=1).count()
        coauthored = books.filter(authors=author, author_count__gt=1).count()
        author_labels.append(str(author))
        solo_data.append(solo)
        co_data.append(coauthored)

    return render(request, "statistics.html", {
        "genre_labels": genre_labels,
        "genre_data": genre_data,
        "country_labels": country_labels,
        "country_data": country_data,
        "author_labels": author_labels,
        "solo_data": solo_data,
        "co_data": co_data,
    })

def log_action(user, action_type, details):
    if user.is_authenticated:
        ActionLog.objects.create(user=user, action_type=action_type, details=details)


def is_auditor(user):
    return user.groups.filter(name="Auditor").exists()

def logs_view(request):
    if request.user.role != "auditor":
        return redirect("home")
    logs = ActionLog.objects.all().order_by("-timestamp")

    action_filter = request.GET.get("action_type")
    user_filter = request.GET.get("user")

    if action_filter:
        logs = logs.filter(action_type=action_filter)
    if user_filter:
        logs = logs.filter(user__username__icontains=user_filter)

    return render(request, "logs.html", {"logs": logs})

@role_required(["admin"])
def export_statistics(request,filetype):
    genres = Genre.objects.all()
    genre_data = [(g.name, g.books.count()) for g in genres]

    countries = Country.objects.all()
    country_data = [(c.name, c.authors.count()) for c in countries]

    books = Book.objects.annotate(author_count=Count("authors"))
    author_data = []
    for author in Author.objects.all():
        solo = books.filter(authors=author, author_count=1).count()
        coauthored = books.filter(authors=author, author_count__gt=1).count()
        author_data.append((str(author), solo, coauthored))

    response = HttpResponse(
        content_type="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"
    )
    response["Content-Disposition"] = 'attachment; filename="statistics.xlsx"'

    wb = Workbook()

    ws1 = wb.active
    ws1.title = "Genuri"
    ws1.append(["Gen", "Număr cărți"])
    for row in genre_data:
        ws1.append(row)

    ws2 = wb.create_sheet(title="Țări")
    ws2.append(["Țară", "Număr autori"])
    for row in country_data:
        ws2.append(row)

    ws3 = wb.create_sheet(title="Autori")
    ws3.append(["Autor", "Cărți solo", "Cărți coautor"])
    for row in author_data:
        ws3.append(row)

    wb.save(response)
    return response