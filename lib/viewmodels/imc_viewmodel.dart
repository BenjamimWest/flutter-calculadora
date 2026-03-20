import 'package:flutter/material.dart';
import '../models/pessoa_model.dart';
import '../models/resultado_imc_model.dart';

class ImcViewModel extends ChangeNotifier {
  Pessoa pessoa = Pessoa(idade: 25, genero: 'Masculino', peso: 70, altura: 1.75);
  ResultadoImc? resultado;

  void atualizarIdade(int novaIdade) {
    pessoa.idade = novaIdade;
    notifyListeners();
  }

  void atualizarGenero(String novoGenero) {
    pessoa.genero = novoGenero;
    notifyListeners();
  }

  void atualizarPeso(double novoPeso) {
    pessoa.peso = novoPeso;
    notifyListeners();
  }

  void atualizarAltura(double novaAltura) {
    pessoa.altura = novaAltura;
    notifyListeners();
  }

  void calcularImc() {
    if (pessoa.altura <= 0) return;

    double imc = pessoa.peso / (pessoa.altura * pessoa.altura);

    String classificacao = '';
    double percentual = 0.0;
    String caminhoImagem = '';

    // Limites de IMC (Adultos vs Idosos)
    double limiteAbaixo = pessoa.idade > 65 ? 22.0 : 18.5;
    double limiteNormal = pessoa.idade > 65 ? 27.0 : 25.0;
    double limiteSobrepeso = pessoa.idade > 65 ? 30.0 : 30.0;
    double limiteObesidade = 40.0;

    if (imc < limiteAbaixo) {
      classificacao = 'Abaixo do peso';
      percentual = (imc / limiteAbaixo) * 0.2; // 0 a 0.2
      caminhoImagem = 'assets/images/abaixo.png';
    } else if (imc < limiteNormal) {
      classificacao = 'Peso normal';
      percentual = 0.2 + ((imc - limiteAbaixo) / (limiteNormal - limiteAbaixo)) * 0.2; // 0.2 a 0.4
      caminhoImagem = 'assets/images/normal.png';
    } else if (imc < limiteSobrepeso) {
      classificacao = 'Sobrepeso';
      percentual = 0.4 + ((imc - limiteNormal) / (limiteSobrepeso - limiteNormal)) * 0.2; // 0.4 a 0.6
      caminhoImagem = 'assets/images/sobrepeso.png';
    } else if (imc < limiteObesidade) {
      classificacao = 'Obesidade - Pelo amor de Deus, vai emagrecer seu balão!';
      percentual = 0.6 + ((imc - limiteSobrepeso) / (limiteObesidade - limiteSobrepeso)) * 0.2; // 0.6 a 0.8
      caminhoImagem = 'assets/images/obesidade.png';
    } else {
      classificacao = 'Obesidade Extrema - Tá explodindo a balança, parece um planeta!!';
      percentual = 0.8 + ((imc - limiteObesidade) / 10.0).clamp(0.0, 1.0) * 0.2; // 0.8 a 1.0
      caminhoImagem = 'assets/images/extrema.png';
    }

    // Usa as mesmas silhuetas para simplificar
    // caminhoImagem = 'assets/images/${caminhoImagem.split('/').last}';


    resultado = ResultadoImc(
      imc: imc,
      classificacao: classificacao,
      percentual: percentual.clamp(0.0, 1.0),
      caminhoImagem: caminhoImagem,
    );

    notifyListeners();
  }
}
