import 'package:flutter_test/flutter_test.dart';

void main() {
  // Pendiente de mocks de Supabase/AppDatabase — se resuelve en la 
  // (QA/hardening), no aquí. Se deja el archivo con skip explícito en vez
  // de eliminarlo, para no perder el hook de CI.
  testWidgets('La app arranca y muestra la pantalla de invernaderos',
      (tester) async {}, skip: true);
}