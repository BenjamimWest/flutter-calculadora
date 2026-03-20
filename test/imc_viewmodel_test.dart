import 'package:flutter_test/flutter_test.dart';
import 'package:calculadora_imc/viewmodels/imc_viewmodel.dart';

void main() {
  group('ImcViewModel Tests', () {
    late ImcViewModel viewModel;

    setUp(() {
      viewModel = ImcViewModel();
    });

    test('Deve calcular o IMC corretamente para um adulto jovem', () {
      // 70kg e 1.75m -> IMC = 22.86 (Normal)
      viewModel.atualizarIdade(25);
      viewModel.atualizarPeso(70);
      viewModel.atualizarAltura(1.75);
      
      viewModel.calcularImc();
      
      expect(viewModel.resultado, isNotNull);
      expect(viewModel.resultado!.imc, closeTo(22.86, 0.01));
      expect(viewModel.resultado!.classificacao, 'Peso normal');
    });

    test('Deve classificar obesidade extrema corretamente', () {
      // 120kg e 1.60m -> IMC = 46.8 (Obesidade Extrema)
      viewModel.atualizarIdade(30);
      viewModel.atualizarPeso(120);
      viewModel.atualizarAltura(1.60);
      
      viewModel.calcularImc();
      
      expect(viewModel.resultado!.classificacao, 'Obesidade Extrema - Tá explodindo a balança, parece um planeta!!');
    });

    test('Lida com idosos diferente (limite normal é maior)', () {
      // Para idoso > 65, IMC = 26.0 (Normal para eles, Sobrepeso para jovens na regra padrão, mas aqui usamos 25 e 27)
      viewModel.atualizarIdade(70);
      viewModel.atualizarPeso(75);
      viewModel.atualizarAltura(1.70); // IMC = 25.95
      
      viewModel.calcularImc();
      
      // Limite normal para idoso é até 27
      expect(viewModel.resultado!.classificacao, 'Peso normal');
    });
  });
}
