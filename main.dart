import 'dart:io';

// Задание 1. Класс Book
class Book {
  String title;
  String author;
  int year;
  bool isAvailable;

  Book({
    required this.title,
    required this.author,
    required this.year,
    this.isAvailable = true,
  });

  void showInfo() {
    String status = isAvailable ? 'Доступна' : 'Выдана';
    print('«$title» — $author ($year г.) | Статус: $status');
  }
}

// Задание 3. Функция поиска книги (возвращает nullable-тип Book?)
Book? findBookByTitle(List<Book> catalog, String query) {
  String normalizedQuery = query.trim().toLowerCase();
  for (var book in catalog) {
    if (book.title.toLowerCase() == normalizedQuery) {
      return book;
    }
  }
  return null;
}

// Вспомогательная функция безопасного чтения строки из консоли
String readInput(String prompt) {
  stdout.write(prompt);
  return stdin.readLineSync()?.trim() ?? '';
}

// Дополнительное задание. Создание и добавление новой книги
void addNewBook(List<Book> catalog) {
  print('\n--- Добавление новой книги ---');

  String title = readInput('Введите название книги: ');
  if (title.isEmpty) {
    print('Ошибка: Название книги не может быть пустым.');
    return;
  }

  // Проверка на дубликат
  if (findBookByTitle(catalog, title) != null) {
    print('Ошибка: Книга с таким названием уже есть в библиотеке.');
    return;
  }

  String author = readInput('Введите автора: ');
  if (author.isEmpty) {
    print('Ошибка: Имя автора не может быть пустым.');
    return;
  }

  String yearInput = readInput('Введите год выпуска: ');
  int? year = int.tryParse(yearInput);
  int currentYear = DateTime.now().year;

  if (year == null || year < 1450 || year > currentYear) {
    print('Ошибка: Укажите корректный год (от 1450 до $currentYear).');
    return;
  }

  catalog.add(Book(title: title, author: author, year: year));
  print('Успешно! Книга «$title» добавлена в каталог.');
}

void main() {
  // Задание 2. Каталог книг (минимум 5 книг)
  List<Book> library = [
    Book(title: '1984', author: 'Джордж Оруэлл', year: 1949),
    Book(title: 'Мастер и Маргарита', author: 'Михаил Булгаков', year: 1967),
    Book(
      title: 'Преступление и наказание',
      author: 'Фёдор Достоевский',
      year: 1866,
    ),
    Book(
      title: 'Гарри Поттер и философский камень',
      author: 'Дж. К. Роулинг',
      year: 1997,
      isAvailable: false,
    ),
    Book(
      title: 'Маленький принц',
      author: 'Антуан де Сент-Экзюпери',
      year: 1943,
    ),
  ];

  bool isRunning = true;

  // Задание 5. Консольное меню
  while (isRunning) {
    print('''

===== БИБЛИОТЕКА =====
1. Показать все книги
2. Найти книгу
3. Выдать книгу
4. Вернуть книгу
5. Добавить новую книгу
6. Выход
=====================''');

    String choiceInput = readInput('Выберите действие: ');

    // Задание 6. Обработка ошибок ввода через tryParse
    int? choice = int.tryParse(choiceInput);

    if (choice == null) {
      print('Ошибка: Введите число от 1 до 6, а не буквы или символы.');
      continue;
    }

    switch (choice) {
      case 1:
        // Вывод всех книг с помощью цикла
        print('\n--- Каталог библиотеки ---');
        if (library.isEmpty) {
          print('В библиотеке пока нет книг.');
        } else {
          for (int i = 0; i < library.length; i++) {
            stdout.write('${i + 1}. ');
            library[i].showInfo();
          }
        }
        break;

      case 2:
        // Поиск книги
        String query = readInput('\nВведите название книги для поиска: ');
        Book? foundBook = findBookByTitle(library, query);

        if (foundBook != null) {
          print('Книга найдена:');
          foundBook.showInfo();
        } else {
          print('Книга не найдена.');
        }
        break;

      case 3:
        // Задание 4. Выдача книги
        String query = readInput('\nВведите название книги для выдачи: ');
        Book? bookToIssue = findBookByTitle(library, query);

        if (bookToIssue == null) {
          print('Книга не найдена.');
        } else if (!bookToIssue.isAvailable) {
          print('Невозможно выдать: книга «${bookToIssue.title}» уже занята.');
        } else {
          bookToIssue.isAvailable = false;
          print('Вы успешно взяли книгу «${bookToIssue.title}».');
        }
        break;

      case 4:
        // Задание 4. Возврат книги
        String query = readInput('\nВведите название книги для возврата: ');
        Book? bookToReturn = findBookByTitle(library, query);

        if (bookToReturn == null) {
          print('Книга не найдена.');
        } else if (bookToReturn.isAvailable) {
          print(
            'Ошибка: книга «${bookToReturn.title}» уже находится в библиотеке.',
          );
        } else {
          bookToReturn.isAvailable = true;
          print(
            'Спасибо! Книга «${bookToReturn.title}» возвращена в библиотеку.',
          );
        }
        break;

      case 5:
        // Дополнительное задание
        addNewBook(library);
        break;

      case 6:
        print('Выход из программы. До свидания!');
        isRunning = false;
        break;

      default:
        // Обработка несуществующего номера меню
        print(
          'Ошибка: Действия с номером $choice не существует. Выберите от 1 до 6.',
        );
    }
  }
}
