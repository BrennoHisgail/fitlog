// Formatação em português, sem depender de pacote de internacionalização.

const _diasSemana = ['Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sáb', 'Dom'];
const diasSemanaCompletos = [
  'Segunda',
  'Terça',
  'Quarta',
  'Quinta',
  'Sexta',
  'Sábado',
  'Domingo',
];
const _meses = [
  'jan',
  'fev',
  'mar',
  'abr',
  'mai',
  'jun',
  'jul',
  'ago',
  'set',
  'out',
  'nov',
  'dez',
];
const _mesesCompletos = [
  'janeiro',
  'fevereiro',
  'março',
  'abril',
  'maio',
  'junho',
  'julho',
  'agosto',
  'setembro',
  'outubro',
  'novembro',
  'dezembro',
];

/// 1 = segunda ... 7 = domingo (igual a DateTime.weekday).
String siglaDia(int diaSemana) => _diasSemana[diaSemana - 1].toUpperCase();

/// "Qua, 19 nov"
String formatarDataCurta(DateTime d) =>
    '${_diasSemana[d.weekday - 1]}, ${d.day} ${_meses[d.month - 1]}';

/// "Quarta, 19 de novembro"
String formatarDataLonga(DateTime d) =>
    '${diasSemanaCompletos[d.weekday - 1]}, ${d.day} de '
    '${_mesesCompletos[d.month - 1]}';

String mesCurto(DateTime d) => _meses[d.month - 1].toUpperCase();

/// "07:05"
String formatarHora(DateTime d) =>
    '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

/// 42.5 -> "42,5" ; 40.0 -> "40"
String formatarKg(double kg) {
  final texto = kg == kg.roundToDouble()
      ? kg.toStringAsFixed(0)
      : kg.toStringAsFixed(1);
  return texto.replaceAll('.', ',');
}

/// "1h 05min" / "52 min"
String formatarDuracao(int minutos) {
  if (minutos < 60) return '$minutos min';
  final h = minutos ~/ 60;
  final m = minutos % 60;
  return '${h}h ${m.toString().padLeft(2, '0')}min';
}

/// "23:14" ou "1:02:09" (cronômetro)
String formatarCronometro(Duration d) {
  final h = d.inHours;
  final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
  final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
  return h > 0 ? '$h:$m:$s' : '$m:$s';
}

/// Aceita "42,5" ou "42.5".
double? lerKg(String texto) =>
    double.tryParse(texto.trim().replaceAll(',', '.'));
