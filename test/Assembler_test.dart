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
  test('Assembler', () {
    final s = SymbolTable();
    final asm = [
      '@R0',
      'D=M',
      '@R1',
      'D=D-M',
      '@ITSR0',
      'D;JGT',
      '@R1',
      'D=M',
      '@OUTPUT_D',
      '0;JMP',
      '(ITSR0)',
      '@R0',
      'D=M',
      '(OUTPUT_D)',
      '@R2',
      'M=D',
      '(END)',
      '@END',
      '0;JMP',
    ];
    assemble(asm, s);
    expect(assemble(asm, s), [
      '0000000000000000',
      '1111110000010000',
      '0000000000000001',
      '1111010011010000',
      '0000000000001010',
      '1110001100000001',
      '0000000000000001',
      '1111110000010000',
      '0000000000001100',
      '1110101010000111',
      '0000000000000000',
      '1111110000010000',
      '0000000000000010',
      '1110001100001000',
      '0000000000001110',
      '1110101010000111',
    ]);
  });
}
