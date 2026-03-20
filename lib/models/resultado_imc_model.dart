class ResultadoImc {
  final double imc;
  final String classificacao;
  final double percentual; // 0.0 a 1.0 representando a posição no espectro
  final String caminhoImagem;

  ResultadoImc({
    required this.imc,
    required this.classificacao,
    required this.percentual,
    required this.caminhoImagem,
  });
}
