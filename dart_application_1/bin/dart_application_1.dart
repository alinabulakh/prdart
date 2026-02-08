import 'dart:io';
import 'dart:math';

void main() {
  stdout.write("Введите первое число: ");
  String input = stdin.readLineSync() ?? '0'; 
  double a = double.tryParse(input) ?? 0.0; 

  stdout.write("Введите второе число: ");
  String input1 = stdin.readLineSync() ?? '0';
  double b = double.tryParse(input1) ?? 0.0;

  stdout.write("Введите операцию (+, -, *, /, ~/, %, ^, c, l): ");
  stdout.write("\nгде: ^ - степень, c - сравнения, l - логические операции\n");
  String? operation = stdin.readLineSync();

  switch (operation) {
    case '+':
      double result = a + b;
      print('Сложение: $a + $b = $result');
      break;
      
    case '-':
      double result = a - b;
      print('Вычитание: $a - $b = $result');
      break;
      
    case '*':
      double result = a * b;
      print('Умножение: $a * $b = $result');
      break;
      
    case '/':
      if (b != 0) {
        double result = a / b;
        print('Деление: $a / $b = $result');
      } else {
        print('Ошибка: деление на ноль!');
      }
      break;
      
    case '~/':
      if (b.toInt() != 0) {
        int result = a.toInt() ~/ b.toInt();
        print('Целочисленное деление: $a ~/ $b = $result');
      } else {
        print('Ошибка: деление на ноль!');
      }
      break;
      
    case '%':
      if (b.toInt() != 0) {
        int result = a.toInt() % b.toInt();
        print('Остаток от деления: $a % $b = $result');
      } else {
        print('Ошибка: деление на ноль!');
      }
      break;
      
    case '^':
    case 'pow':
      num result = pow(a, b);
      print('Возведение в степень: $a ^ $b = $result');
      break;
      
    case 'c':
    case 'compare':
      print('ОПЕРАЦИИ СРАВНЕНИЯ');
      print('Равно: $a == $b = ${a == b}');
      print('Не равно: $a != $b = ${a != b}');
      print('Больше: $a > $b = ${a > b}');
      print('Меньше: $a < $b = ${a < b}');
      print('Больше или равно: $a >= $b = ${a >= b}');
      print('Меньше или равно: $a <= $b = ${a <= b}');
      break;
      
    case 'l':
    case 'logic':
      print('ЛОГИЧЕСКИЕ ОПЕРАЦИИ');
      print('Логическое И (&&): ($a > 5) && ($b < 5) = ${(a > 5) && (b < 5)}');
      print('Логическое ИЛИ (||): ($a < 5) || ($b > 5) = ${(a < 5) || (b > 5)}');
      print('Логическое НЕ (!): !($a == $b) = ${!(a == b)}');
      break;
      
    default:
      print('Неизвестная операция');
      print('Доступные операции: +, -, *, /, ~/, %, ^, c (сравнения), l (логические)');
      break;
  }
}