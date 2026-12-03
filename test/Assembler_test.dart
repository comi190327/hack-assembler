import 'package:HackAssembler/Assembler.dart';
import 'package:HackAssembler/SymbolTable.dart';
import 'package:test/test.dart';

void main() {
  test('Assembler', () {
    final s = SymbolTable();
    expect(assemble(['@2', 'D=A', '@8', 'D=D+A', '@0', 'M=D'], s), [
      '0000000000000010',
      '1110110000010000',
      '0000000000001000',
      '1110000010010000',
      '0000000000000000',
      '1110001100001000',
    ]);
  });
  test('Assembler', () {
    final s = SymbolTable();
    expect(assemble(['@2', 'D=A', '@8', 'D=D+A', '@R0', 'M=D'], s), [
      '0000000000000010',
      '1110110000010000',
      '0000000000001000',
      '1110000010010000',
      '0000000000000000',
      '1110001100001000',
    ]);
  });
}
