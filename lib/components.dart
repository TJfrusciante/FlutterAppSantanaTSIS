import 'package:flutter/material.dart';

class ComponentsPage extends StatefulWidget {
  const ComponentsPage({super.key});

  @override
  State<ComponentsPage> createState() => _ComponentsPageState();
}

class _ComponentsPageState extends State<ComponentsPage> {
  // Variáveis de estado para os componentes interativos
  bool _chk = false;
  bool _sw = false;
  String _radio = 'A';
  double _slider = 40;
  int _seg = 0;
  String _txt = '';
  String? _drop = 'A';
  final TextEditingController _textController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _textController.addListener(() {
      setState(() => _txt = _textController.text);
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _showAlert() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Alerta'),
        content: const Text('Exemplo de AlertDialog.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fechar'),
          ),
        ],
      ),
    );
  }

  void _showSnackbar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Ação realizada com sucesso!'),
        action: SnackBarAction(
          label: 'Fechar',
          onPressed: () {},
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meus Componentes Flutter'),
        backgroundColor: Colors.blue.shade800,
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header pessoal
            Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue.shade200, width: 1),
              ),
              child: Column(
                children: [
                  Text(
                    'Prática de Componentes Flutter',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'por Gabriel Santana',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.blue.shade600,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),

            // 1 - Card
            _buildSectionTitle('1 - Card Widget'),
            Card(
              elevation: 4,
              color: Colors.blue.shade50,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'Este é um exemplo prático do Card widget. '
                  'bom para exibir informações agrupadas de forma moderna.',
                  style: TextStyle(fontSize: 16, color: Colors.blue.shade900),
                  textAlign: TextAlign.justify,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 2 - Container
            _buildSectionTitle('2 - Container Widget'),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 12),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue.shade100, Colors.blue.shade200],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.blue.shade400, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.shade300.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Text(
                'Container com styling completo: gradient, shadow, border radius '
                'e espaçamentos bem definidos. versátil',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.blue.shade900,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 3 - ListView Horizontal
            _buildSectionTitle('3 - ListView Horizontal'),
            SizedBox(
              height: 130,
              child: Scrollbar(
                thumbVisibility: true,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: List.generate(
                    8,
                    (index) => Container(
                      width: 110,
                      margin: const EdgeInsets.all(8),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.blue.shade300, Colors.blue.shade500],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.blue.shade300.withOpacity(0.4),
                            blurRadius: 6,
                            offset: const Offset(2, 2),
                          ),
                        ],
                      ),
                      child: Text(
                        'Item ${index + 1}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 4 - GridView
            _buildSectionTitle('4 - GridView Layout'),
            GridView.count(
              shrinkWrap: true,
              crossAxisCount: 3,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              physics: const NeverScrollableScrollPhysics(),
              children: List.generate(
                9,
                (index) => Card(
                  elevation: 3,
                  color: Colors.blue.shade100,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.widgets,
                          color: Colors.blue.shade700,
                          size: 24,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Grid ${index + 1}',
                          style: TextStyle(
                            color: Colors.blue.shade800,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 5 - Stack
            _buildSectionTitle('5 - Stack e Posicionamento'),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 8),
              height: 160,
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Stack(
                children: [
                  // Fundo
                  Container(
                    width: double.infinity,
                    height: 120,
                    margin: const EdgeInsets.only(top: 20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.blue.shade300, Colors.blue.shade500],
                      ),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(16),
                        topRight: Radius.circular(16),
                      ),
                    ),
                  ),

                  // Ícone central
                  const Positioned(
                    top: 40,
                    left: 0,
                    right: 0,
                    child: Icon(
                      Icons.auto_awesome,
                      size: 50,
                      color: Colors.white,
                    ),
                  ),

                  // Texto inferior
                  const Positioned(
                    bottom: 20,
                    left: 0,
                    right: 0,
                    child: Text(
                      'Stack - Elementos sobrepostos',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // 6 - ConstrainedBox
            _buildSectionTitle('6 - ConstrainedBox com Limites'),
            Center(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    minWidth: 200,
                    maxWidth: 280,
                    minHeight: 90,
                    maxHeight: 120,
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.blue.shade600, Colors.blue.shade800],
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      'Este componente respeita limites de tamanho!\n'
                      'Máximo: 280x120 pixels\n',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 7 - SingleChildScrollView
            _buildSectionTitle('7 - SingleChildScrollView'),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blue.shade300),
                borderRadius: BorderRadius.circular(16),
                color: Colors.white,
              ),
              height: 200,
              child: SingleChildScrollView(
                child: Column(
                  children: List.generate(
                    25,
                    (index) => Container(
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: index % 2 == 0
                            ? Colors.blue.shade50
                            : Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.arrow_right,
                            color: Colors.blue.shade600,
                            size: 16,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Linha de conteúdo ${index + 1}',
                            style: TextStyle(color: Colors.blue.shade800),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 8 - Botões
            _buildSectionTitle('8 - Botões Interativos'),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                ElevatedButton.icon(
                  onPressed: _showSnackbar,
                  icon: const Icon(Icons.send),
                  label: const Text('Elevated'),
                ),
                FilledButton.icon(
                  onPressed: _showSnackbar,
                  icon: const Icon(Icons.check_circle),
                  label: const Text('Filled'),
                ),
                OutlinedButton.icon(
                  onPressed: _showSnackbar,
                  icon: const Icon(Icons.share),
                  label: const Text('Outlined'),
                ),
                TextButton(
                  onPressed: _showSnackbar,
                  child: const Text('Text Button'),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // 9 - IconButton
            _buildSectionTitle('9 - IconButton'),
            Wrap(
              spacing: 12,
              children: [
                IconButton(
                  onPressed: _showSnackbar,
                  icon: const Icon(Icons.thumb_up),
                ),
                IconButton(
                  onPressed: _showSnackbar,
                  icon: const Icon(Icons.favorite),
                  color: Colors.red,
                ),
                IconButton(
                  onPressed: _showSnackbar,
                  icon: const Icon(Icons.download),
                  tooltip: 'Baixar',
                ),
              ],
            ),
            const SizedBox(height: 20),

            // 10 - SegmentedButton
            _buildSectionTitle('10 - SegmentedButton'),
            SegmentedButton<int>(
              segments: const [
                ButtonSegment(
                  value: 0,
                  label: Text('A'),
                  icon: Icon(Icons.looks_one),
                ),
                ButtonSegment(
                  value: 1,
                  label: Text('B'),
                  icon: Icon(Icons.looks_two),
                ),
                ButtonSegment(
                  value: 2,
                  label: Text('C'),
                  icon: Icon(Icons.looks_3),
                ),
              ],
              selected: {_seg},
              onSelectionChanged: (Set<int> newSelection) {
                setState(() => _seg = newSelection.first);
              },
            ),
            const SizedBox(height: 20),

            // 11 - Badge
            _buildSectionTitle('11 - Badge'),
            Wrap(
              spacing: 16,
              children: [
                Badge(
                  label: const Text('3'),
                  backgroundColor: Colors.blue,
                  child: IconButton(
                    onPressed: _showSnackbar,
                    icon: const Icon(Icons.notifications),
                  ),
                ),
                Badge(
                  label: const Text('Novo'),
                  child: ElevatedButton(
                    onPressed: _showSnackbar,
                    child: const Text('Produto'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // 12 - AlertDialog
            _buildSectionTitle('12 - AlertDialog'),
            ElevatedButton(
              onPressed: _showAlert,
              child: const Text('Mostrar Alerta'),
            ),
            const SizedBox(height: 20),

            // 13 - Checkbox
            _buildSectionTitle('13 - Checkbox'),
            Row(
              children: [
                Checkbox(
                  value: _chk,
                  onChanged: (v) => setState(() => _chk = v!),
                ),
                const Text('Aceito os termos e condições'),
              ],
            ),
            const SizedBox(height: 20),

            // 14 - Chip
            _buildSectionTitle('14 - Chip'),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                const Chip(label: Text('Simples')),
                const Chip(
                  avatar: CircleAvatar(child: Icon(Icons.person, size: 14)),
                  label: Text('Avatar'),
                ),
                InputChip(
                  label: const Text('Selecionável'),
                  selected: _chk,
                  onSelected: (v) => setState(() => _chk = v),
                ),
                const ChoiceChip(label: Text('Opção A'), selected: false),
              ],
            ),
            const SizedBox(height: 20),

            // 15 - Menu e Dropdown
            _buildSectionTitle('15 - Menu e Dropdown'),
            Row(
              children: [
                PopupMenuButton<String>(
                  onSelected: (value) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Item $value selecionado')),
                    );
                  },
                  itemBuilder: (context) => const [
                    PopupMenuItem(value: 'a', child: Text('Item 1')),
                    PopupMenuItem(value: 'b', child: Text('Item 2')),
                    PopupMenuItem(value: 'c', child: Text('Item 3')),
                  ],
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.menu),
                    label: const Text('PopupMenu'),
                  ),
                ),
                const SizedBox(width: 12),
                DropdownButton<String>(
                  value: _drop,
                  items: const [
                    DropdownMenuItem(value: 'A', child: Text('Opção A')),
                    DropdownMenuItem(value: 'B', child: Text('Opção B')),
                    DropdownMenuItem(value: 'C', child: Text('Opção C')),
                  ],
                  onChanged: (v) => setState(() => _drop = v),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // 16 - Radio
            _buildSectionTitle('16 - Radio Button'),
            Row(
              children: [
                Radio<String>(
                  value: 'A',
                  groupValue: _radio,
                  onChanged: (v) => setState(() => _radio = v!),
                ),
                const Text('A'),
                const SizedBox(width: 12),
                Radio<String>(
                  value: 'B',
                  groupValue: _radio,
                  onChanged: (v) => setState(() => _radio = v!),
                ),
                const Text('B'),
                const SizedBox(width: 12),
                Radio<String>(
                  value: 'C',
                  groupValue: _radio,
                  onChanged: (v) => setState(() => _radio = v!),
                ),
                const Text('C'),
              ],
            ),
            const SizedBox(height: 20),

            // 17 - Slider
            _buildSectionTitle('17 - Slider'),
            Slider(
              value: _slider,
              min: 0,
              max: 100,
              divisions: 10,
              label: _slider.round().toString(),
              onChanged: (v) => setState(() => _slider = v),
            ),
            Text(
              'Valor atual: ${_slider.round()}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // 18 - Switch
            _buildSectionTitle('18 - Switch'),
            Row(
              children: [
                Switch(value: _sw, onChanged: (v) => setState(() => _sw = v)),
                Text(
                  _sw ? 'Ligado' : 'Desligado',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: _sw ? Colors.green : Colors.grey,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // 19 - TextField
            _buildSectionTitle('19 - TextField'),
            TextField(
              controller: _textController,
              decoration: const InputDecoration(
                labelText: 'Digite algo...',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.edit),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Você digitou: $_txt',
              style: TextStyle(
                color: Colors.blue.shade800,
                fontWeight: FontWeight.w500,
              ),
            ),

            // Rodapé
            Container(
              margin: const EdgeInsets.only(top: 30),
              padding: const EdgeInsets.all(16),
              child: Text(
                'Prática concluída por Gabriel Santana\n'
                'Explorando os componentes do Flutter',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.blue.shade600,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Método auxiliar para títulos de seção
  Widget _buildSectionTitle(String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 18,
          color: Colors.blue.shade800,
        ),
      ),
    );
  }
}