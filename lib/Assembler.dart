import 'package:HackAssembler/Code.dart';
import 'package:HackAssembler/Parser.dart';
import 'package:HackAssembler/SymbolTable.dart';

List<String> assemble(List<String> asm) {
  final p = Parser(asm);
  final c = Code();
  final s = SymbolTable();
  final codes = <String>[];
  while (p.hasMoreLines()) {
    p.advance();
    switch (p.instructionType()) {
      case InstructionType.A:
        final n = s.getAddress(p.symbol());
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
        break; //TODO Lの場合は何もしない
    }
  }
  return codes;
}
