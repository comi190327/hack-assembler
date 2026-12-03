import 'package:HackAssembler/Code.dart';
import 'package:HackAssembler/Parser.dart';
import 'package:HackAssembler/SymbolTable.dart';

List<String> assemble(List<String> asm, SymbolTable s) {
  final p = Parser(asm);
  final c = Code();
  int address = 16;
  final codes = <String>[];
  while (p.hasMoreLines()) {
    p.advance();
    switch (p.instructionType()) {
      case InstructionType.A:
        final symbol = p.symbol();
        final n = s.contains(symbol) ? s.getAddress(symbol) : 0;
        if (!s.contains(symbol) && symbol.startsWith(RegExp(r'[a-z]'))) {
          s.addEntry(symbol, address);
          address += 1;
        }
        final str = n.toRadixString(2);
        codes.add(str.padLeft(16, '0'));
        break;
      case InstructionType.C:
        final comp = c.comp(p.comp());
        final dest = c.dest(p.dest());
        final jump = c.jump(p.jump());
        codes.add('111$comp$dest$jump');
        break;
      case InstructionType.L:
        s.addEntry(p.symbol(), codes.length);
        break;
    }
  }
  return codes;
}
