import 'package:HackAssembler/SymbolTable.dart';
import 'package:test/test.dart';

void main() {
  group('getAddress', () {
    test('number', () {
      final symbol = SymbolTable();
      expect(symbol.getAddress('0'), 0);
      expect(symbol.getAddress('3'), 3);
      expect(symbol.getAddress('5'), 5);
    });
  });
}
