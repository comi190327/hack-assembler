import 'package:HackAssembler/SymbolTable.dart';
import 'package:test/test.dart';

void main() {
  group('getAddress', () {
    test('定義済みシンボル', () {
      final symbol = SymbolTable();
      expect(symbol.getAddress('R0'), 0);
      expect(symbol.getAddress('R1'), 1);
      expect(symbol.getAddress('R2'), 2);
      expect(symbol.getAddress('R3'), 3);
      expect(symbol.getAddress('R4'), 4);
      expect(symbol.getAddress('R5'), 5);
      expect(symbol.getAddress('R6'), 6);
      expect(symbol.getAddress('R7'), 7);
      expect(symbol.getAddress('R8'), 8);
      expect(symbol.getAddress('R9'), 9);
      expect(symbol.getAddress('R10'), 10);
      expect(symbol.getAddress('R11'), 11);
      expect(symbol.getAddress('R12'), 12);
      expect(symbol.getAddress('R13'), 13);
      expect(symbol.getAddress('R14'), 14);
      expect(symbol.getAddress('R15'), 15);
      expect(symbol.getAddress('SP'), 0);
      expect(symbol.getAddress('LCL'), 1);
      expect(symbol.getAddress('ARG'), 2);
      expect(symbol.getAddress('THIS'), 3);
      expect(symbol.getAddress('THAT'), 4);
      expect(symbol.getAddress('SCREEN'), 0x4000);
      expect(symbol.getAddress('KBD'), 0x6000);
    });

    test('number', () {
      final symbol = SymbolTable();
      expect(symbol.getAddress('0'), 0);
      expect(symbol.getAddress('3'), 3);
      expect(symbol.getAddress('5'), 5);
    });
  });
}
