import 'package:flutter/material.dart';

class ComponentsPage extends StatelessWidget {
  const ComponentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Componentes semana 8')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSectionTitle('Botões'),
          ElevatedButton(
            onPressed: () {},
            child: const Text('Exemplo de Elevated Button'),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: () {},
            child: const Text('Exemplo de Outlined Button'),
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () {},
            child: const Text('Exemplo de Text Button'),
          ),
          const SizedBox(height: 16),

          _buildSectionTitle('Entradas do usuário'),
          TextField(
            decoration: InputDecoration(
              labelText: 'Texto de entrada',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 8),
          SwitchListTile(
            title: const Text('Exemplo de Switch ListTile'),
            value: true,
            onChanged: (bool value) {},
          ),
          const SizedBox(height: 8),
          CheckboxListTile(
            title: const Text('Exemplo de Checkbox ListTile'),
            value: true,
            onChanged: (bool? value) {},
          ),
          const SizedBox(height: 16),

          _buildSectionTitle('Indicadores'),
          const CircularProgressIndicator(),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: 0.7,
            backgroundColor: Colors.grey[300],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }
}
