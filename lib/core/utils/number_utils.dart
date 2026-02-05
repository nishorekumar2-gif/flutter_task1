/// Single Responsibility: number-related utilities only.
abstract final class NumberUtils {
  NumberUtils._();

  static String isOddOrEven(int input) {
    return (input % 2).abs() == 0 ? 'Even' : 'Odd';
  }
}
