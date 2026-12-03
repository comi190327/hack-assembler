import 'dart:io';

import 'package:HackAssembler/Assembler.dart';
import 'package:HackAssembler/SymbolTable.dart';

void main(List<String> arguments) async {
  // print('Hello, $arguments!'); // Change this line
  final f = File(arguments[0]);
  RegExp exp = RegExp(r'(?<File>.*)\.asm$');
  final match = exp.firstMatch(arguments[0])!;
  final lines = await f.readAsLines();
  final s = SymbolTable();
  assemble(lines, s);
  final codes = assemble(lines, s);
  final name = match.namedGroup('File');
  final hack = File('$name.hack').openWrite();
  hack.done.ignore();
  try {
    // If one of these isn't awaited, then errors will pass silently!
    hack.writeAll(codes, '\n');
    await hack.flush();
    await hack.close();
  } on FileSystemException catch (e) {
    print('Error writing file: $e');
  }
}
