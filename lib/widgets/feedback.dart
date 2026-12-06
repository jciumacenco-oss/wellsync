import 'package:material_ui/material_ui.dart';

/// Feedback vizual comun: alertă verde de succes, alertă roșie de eroare
/// și fereastră de confirmare pentru acțiuni periculoase (ștergere, ieșire).

void arataSucces(BuildContext context, String mesaj) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Row(children: [
          const Icon(Icons.check_circle, color: Colors.white),
          const SizedBox(width: 10),
          Expanded(child: Text(mesaj)),
        ]),
        backgroundColor: const Color(0xFF2E7D32),
        behavior: SnackBarBehavior.floating,
      ),
    );
}

void arataEroare(BuildContext context, String mesaj) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(mesaj),
        backgroundColor: const Color(0xFFC0392B),
        behavior: SnackBarBehavior.floating,
      ),
    );
}

Future<bool> confirma(
  BuildContext context, {
  required String titlu,
  required String mesaj,
  String actiune = 'Șterge',
}) async {
  final rezultat = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(titlu),
      content: Text(mesaj),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: const Text('Anulează'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(actiune),
        ),
      ],
    ),
  );
  return rezultat ?? false;
}
