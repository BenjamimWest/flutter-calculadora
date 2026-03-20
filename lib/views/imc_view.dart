import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/imc_viewmodel.dart';

class ImcView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora de IMC'),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Consumer<ImcViewModel>(
          builder: (context, viewModel, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildFormulario(context, viewModel),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: viewModel.calcularImc,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.teal,
                  ),
                  child: const Text(
                    'Calcular IMC',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
                const SizedBox(height: 32),
                if (viewModel.resultado != null) _buildResultado(viewModel),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildFormulario(BuildContext context, ImcViewModel viewModel) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Gênero:', style: TextStyle(fontSize: 16)),
                DropdownButton<String>(
                  value: viewModel.pessoa.genero,
                  items: <String>['Masculino', 'Feminino'].map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    if (newValue != null) viewModel.atualizarGenero(newValue);
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildSlider(
              titulo: 'Idade',
              unidade: 'anos',
              valor: viewModel.pessoa.idade.toDouble(),
              min: 5,
              max: 120,
              divisions: 115,
              onChanged: (val) => viewModel.atualizarIdade(val.toInt()),
            ),
            const SizedBox(height: 16),
            _buildSlider(
              titulo: 'Peso',
              unidade: 'kg',
              valor: viewModel.pessoa.peso,
              min: 20,
              max: 200,
              divisions: 360,
              onChanged: viewModel.atualizarPeso,
            ),
            const SizedBox(height: 16),
            _buildSlider(
              titulo: 'Altura',
              unidade: 'm',
              valor: viewModel.pessoa.altura,
              min: 1.0,
              max: 2.5,
              divisions: 150,
              onChanged: viewModel.atualizarAltura,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSlider({
    required String titulo,
    required String unidade,
    required double valor,
    required double min,
    required double max,
    required int divisions,
    required ValueChanged<double> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(titulo, style: const TextStyle(fontSize: 16)),
            Text('${valor.toStringAsFixed(titulo == 'Altura' ? 2 : 1)} $unidade',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.teal)),
          ],
        ),
        Slider(
          value: valor,
          min: min,
          max: max,
          divisions: divisions,
          activeColor: Colors.teal,
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget _buildResultado(ImcViewModel viewModel) {
    final resultado = viewModel.resultado!;
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const Text(
              'Seu Resultado',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text(
              resultado.imc.toStringAsFixed(1),
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
            Text(
              resultado.classificacao,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 24),
            // Indicador Linear
            Stack(
              children: [
                Container(
                  height: 12,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    gradient: const LinearGradient(
                      colors: [Colors.blue, Colors.green, Colors.orange, Colors.red, Colors.purple],
                      stops: [0.0, 0.3, 0.5, 0.7, 1.0],
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  child: Align(
                    alignment: Alignment(resultado.percentual * 2 - 1, 0), // converte 0..1 para -1..1
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.black, width: 2),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Abaixo', style: TextStyle(fontSize: 12)),
                Text('Normal', style: TextStyle(fontSize: 12)),
                Text('Extremo', style: TextStyle(fontSize: 12)),
              ],
            ),
            const SizedBox(height: 24),
            // Imagem representativa
            Container(
              height: 200,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(12),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  resultado.caminhoImagem,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const Center(child: Icon(Icons.broken_image, size: 50, color: Colors.grey));
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
