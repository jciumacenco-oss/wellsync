import 'package:material_ui/material_ui.dart';
import '../services/validators.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/feedback.dart';

/// Contact: informații + formular cu validare client-side.
/// (Harta din varianta web a laboratorului este omisă într-o aplicație mobilă.)
class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nume = TextEditingController();
  final _email = TextEditingController();
  final _mesaj = TextEditingController();

  @override
  void dispose() {
    _nume.dispose();
    _email.dispose();
    _mesaj.dispose();
    super.dispose();
  }

  void _trimite() {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.reset();
    _nume.clear();
    _email.clear();
    _mesaj.clear();
    arataSucces(context, 'Mesajul a fost trimis. Mulțumim!');
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Contact',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                const Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: Icon(Icons.mail_outline),
                        title: Text('contact@wellsync.test'),
                        subtitle: Text('Adresă de exemplu'),
                      ),
                      ListTile(
                        leading: Icon(Icons.school_outlined),
                        title: Text('UTM – Centrul Universitar „B.P. Hasdeu” Cahul'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _nume,
                        textInputAction: TextInputAction.next,
                        decoration: const InputDecoration(
                            labelText: 'Nume', border: OutlineInputBorder()),
                        validator: valideazaNume,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _email,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        decoration: const InputDecoration(
                            labelText: 'E-mail', border: OutlineInputBorder()),
                        validator: valideazaEmail,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _mesaj,
                        maxLines: 4,
                        decoration: const InputDecoration(
                            labelText: 'Mesaj',
                            alignLabelWithHint: true,
                            border: OutlineInputBorder()),
                        validator: (v) => valideazaLungimeMinima(v, 10, 'Mesajul'),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: _trimite,
                          icon: const Icon(Icons.send),
                          label: const Text('Trimite mesajul'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
