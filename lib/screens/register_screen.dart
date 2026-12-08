import 'package:material_ui/material_ui.dart';
import '../services/api.dart';
import '../services/api_client.dart';
import '../services/session.dart';
import '../services/validators.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/feedback.dart';

/// Înregistrare: validare pe client, apoi POST /auth/register (contul nou este mereu „client”).
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nume = TextEditingController();
  final _email = TextEditingController();
  final _parola = TextEditingController();
  final _confirmare = TextEditingController();
  bool _acord = false;
  bool _seTrimite = false;

  @override
  void dispose() {
    _nume.dispose();
    _email.dispose();
    _parola.dispose();
    _confirmare.dispose();
    super.dispose();
  }

  Future<void> _trimite() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _seTrimite = true);
    try {
      final sesiune = await Api.register(_nume.text.trim(), _email.text.trim(), _parola.text);
      await Session.porneste(sesiune);
      if (!mounted) return;
      arataSucces(context, 'Cont creat cu succes.');
      Navigator.pushReplacementNamed(context, '/app');
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() => _seTrimite = false);
      arataEroare(context, e.mesaj); // ex. „Există deja un cont cu acest e-mail.” (409)
    }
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
                  const Text('Creează un cont',
                      style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _nume,
                    decoration: const InputDecoration(
                      labelText: 'Nume',
                      prefixIcon: Icon(Icons.person_outline),
                      border: OutlineInputBorder(),
                    ),
                    validator: valideazaNume,
                  ),
                  const SizedBox(height: 16),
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
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Parolă',
                      prefixIcon: Icon(Icons.lock_outline),
                      border: OutlineInputBorder(),
                    ),
                    validator: valideazaParolaNoua,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _confirmare,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Confirmă parola',
                      prefixIcon: Icon(Icons.lock_reset),
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) {
                      if ((v ?? '').isEmpty) return 'Confirmă parola.';
                      if (v != _parola.text) return 'Parolele nu coincid.';
                      return null;
                    },
                  ),
                  const SizedBox(height: 8),
                  FormField<bool>(
                    validator: (_) =>
                        _acord ? null : 'Trebuie să accepți termenii pentru a continua.',
                    builder: (state) => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CheckboxListTile(
                          contentPadding: EdgeInsets.zero,
                          controlAffinity: ListTileControlAffinity.leading,
                          value: _acord,
                          onChanged: (v) {
                            setState(() => _acord = v ?? false);
                            state.didChange(_acord);
                          },
                          title: const Text(
                              'Înțeleg că WellSync este un instrument de auto-monitorizare, nu de diagnostic.'),
                        ),
                        if (state.hasError)
                          Text(
                            state.errorText!,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.error,
                              fontSize: 12,
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: _seTrimite ? null : _trimite,
                    child: Text(_seTrimite ? 'Se creează...' : 'Creează cont'),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
                    child: const Text('Ai deja cont? Autentifică-te'),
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
