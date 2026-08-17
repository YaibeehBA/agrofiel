import 'package:supabase_flutter/supabase_flutter.dart';

/// `Supabase.initialize(...)` ya se llamó en `main.dart` Este
/// getter es el único punto de acceso al cliente desde `data/` — evita que
/// cada archivo importe `supabase_flutter` y llame `Supabase.instance`
/// directamente, así que si el mecanismo de inicialización cambia algún
/// día, se toca un solo lugar.
SupabaseClient get supabaseClient => Supabase.instance.client;
