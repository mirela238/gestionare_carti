from django.test import TestCase, Client
from django.core.files.uploadedfile import SimpleUploadedFile
from .models import Book, Author, Country, Genre,  ActionLog, CustomUser
from .forms import BookForm, AuthorForm
from PIL import Image
import tempfile

def get_test_image_file():
    image = Image.new('RGB', (100, 100), color='red')
    tmp_file = tempfile.NamedTemporaryFile(suffix='.jpg')
    image.save(tmp_file, format='JPEG')
    tmp_file.seek(0)
    return SimpleUploadedFile(name='test.jpg', content=tmp_file.read(), content_type='image/jpeg')

class BookAppTests(TestCase):
    def setUp(self):
        # Date inițiale pentru teste
        self.country = Country.objects.create(name="Romania", isbn_code="001")
        self.genre = Genre.objects.create(name="Poezie")
        self.author = Author.objects.create(first_name="Mihai", last_name="Eminescu", country=self.country)
        self.user = CustomUser.objects.create_user(username="testuser", password="pass1234", role="admin")
        self.client = Client()
        self.client.login(username="testuser", password="pass1234")
    
    def test_book_form_with_new_author(self):
        cover = get_test_image_file()
        form_data = {
            "title": "Amintiri din copilarie",
            "genre": self.genre.id,
            "filmed": "nu",
            "new_author_first_name": "Ion",
            "new_author_last_name": "Creanga",
            "new_author_country": self.country.id,
        }
        form_files = {"cover_image": cover}
        form = BookForm(data=form_data, files=form_files)
        self.assertTrue(form.is_valid(), form.errors)
        book = form.save()
        self.assertEqual(Book.objects.count(), 1)
        self.assertEqual(book.authors.count(), 1)
        new_author = book.authors.first()
        self.assertEqual(new_author.first_name, "Ion")
        self.assertEqual(new_author.last_name, "Creanga")
        self.assertEqual(new_author.country, self.country)

    def test_book_form_invalid_if_filmed_but_no_movie_title(self):
        cover = get_test_image_file()
        form_data = {
            "title": "Luceafarul",
            "genre": self.genre.id,
            "filmed": "da",
            "movie_title": "",
            "authors": [self.author.id],
        }
        form_files = {"cover_image": cover}
        form = BookForm(data=form_data, files=form_files)
        self.assertFalse(form.is_valid())
        self.assertIn("movie_title", form.errors)

    def test_book_form_with_existing_author(self):
        cover = get_test_image_file()
        form_data = {
            "title": "Scrisoarea III",
            "genre": self.genre.id,
            "filmed": "nu",
            "authors": [self.author.id],
        }
        form_files = {"cover_image": cover}
        form = BookForm(data=form_data, files=form_files)
        self.assertTrue(form.is_valid(), form.errors)
        book = form.save()
        self.assertEqual(Book.objects.count(), 1)
        self.assertEqual(book.authors.count(), 1)
        self.assertEqual(book.authors.first(), self.author)

    def test_author_form_creation(self):
        form_data = {"first_name": "George", "last_name": "Cosbuc", "country": self.country.id}
        form = AuthorForm(data=form_data)
        self.assertTrue(form.is_valid(), form.errors)
        author = form.save()
        self.assertEqual(Author.objects.count(), 2)
        self.assertEqual(author.first_name, "George")
        self.assertEqual(author.country, self.country)

    def test_book_filter_by_genre_and_author(self):
        cover = get_test_image_file()
        book = Book.objects.create(title="Luceafarul", genre=self.genre, cover_image=cover, filmed="nu")
        book.authors.add(self.author)
        books_by_genre = Book.objects.filter(genre=self.genre)
        books_by_author = Book.objects.filter(authors=self.author)
        self.assertIn(book, books_by_genre)
        self.assertIn(book, books_by_author)

    def test_action_log_creation(self):
        ActionLog.objects.create(user=self.user, action_type="add", details="Adaugat carte test")
        log = ActionLog.objects.first()
        self.assertIsNotNone(log)
        self.assertEqual(log.user, self.user)
        self.assertEqual(log.action_type, "add")
        self.assertEqual(log.details, "Adaugat carte test")

    def test_user_login(self):
        client = Client()
        login = client.login(username="testuser", password="pass1234")
        self.assertTrue(login)
