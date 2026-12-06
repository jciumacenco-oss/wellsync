import 'package:material_ui/material_ui.dart';

/// Bară de paginare pentru tabelele din panoul de administrare.
class PaginatieBar extends StatelessWidget {
  final int pagina; // începe de la 0
  final int totalPagini;
  final ValueChanged<int> onSchimbat;

  const PaginatieBar({
    super.key,
    required this.pagina,
    required this.totalPagini,
    required this.onSchimbat,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          tooltip: 'Pagina anterioară',
          onPressed: pagina > 0 ? () => onSchimbat(pagina - 1) : null,
          icon: const Icon(Icons.chevron_left),
        ),
        Text('Pagina ${pagina + 1} din $totalPagini'),
        IconButton(
          tooltip: 'Pagina următoare',
          onPressed: pagina < totalPagini - 1 ? () => onSchimbat(pagina + 1) : null,
          icon: const Icon(Icons.chevron_right),
        ),
      ],
    );
  }
}
