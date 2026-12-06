import 'package:material_ui/material_ui.dart';
import '../services/validators.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/feedback.dart';

/// Autentificare (mock): validare pe client, apoi trecere în aplicație.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _parola = TextEditingController();
  bool _ascuns = true;

  @override
  void dispose() {
    _email.dispose();
    _parola.dispose();
    super.dispose();
  }

  void _trimite() {
    if (!_formKey.currentState!.validate()) return;
    arataSucces(context, 'Autentificare reușită (simulare).');
    Navigator.pushReplacementNamed(context, '/app');
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text('Bun venit înapoi',
                      style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  const Text('Autentifică-te ca să-ți vezi jurnalul.'),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'E-mail',
                      prefixIcon: Icon(Icons.mail_outline),
                      border: OutlineInputBorder(),
                    ),
                    validator: valideazaEmail,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _parola,
                    obscureText: _ascuns,
                    decoration: InputDecoration(
                      labelText: 'Parolă',
                      prefixIcon: const Icon(Icons.lock_outline),
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        tooltip: _ascuns ? 'Arată parola' : 'Ascunde parola',
                        icon: Icon(_ascuns ? Icons.visibility : Icons.visibility_off),
                        onPressed: () => setState(() => _ascuns = !_ascuns),
                      ),
                    ),
                    validator: valideazaParola,
                  ),
                  const SizedBox(height: 24),
                  FilledButton(onPressed: _trimite, child: const Text('Autentificare')),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () => arataSucces(
                        context, 'Autentificarea cu Google va fi conectată la backend (Laborator 7).'),
                    icon: const Icon(Icons.g_mobiledata, size: 28),
                    label: const Text('Continuă cu Google'),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () => Navigator.pushReplacementNamed(context, '/register'),
                    child: const Text('Nu ai cont? Înregistrează-te'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
