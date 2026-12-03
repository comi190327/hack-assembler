class SymbolTable {
  final _table = <String, int>{
    for (var i = 0; i <= 15; i++) 'R$i': i,
    'SP': 0,
    'LCL': 1,
    'ARG': 2,
    'THIS': 3,
    'THAT': 4,
    'SCREEN': 0x4000,
    'KBD': 0x6000,
  };

  void addEntry(String symbol, int address) {
    _table[symbol] = address;
  }

  bool contains(String symbol) {
    return _table.containsKey(symbol) || int.tryParse(symbol) != null;
  }

  int getAddress(String symbol) {
    if (_table.containsKey(symbol)) {
      return _table[symbol]!;
    }
    final address = int.parse(symbol);
    return address;
  }
}
