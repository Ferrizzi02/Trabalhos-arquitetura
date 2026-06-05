# Trabalhos de Arquiteturas de Alto Desempenho

Este repositório contém os projetos desenvolvidos para a disciplina de Arquiteturas de Alto Desempenho na Universidade Federal de São Carlos, sob orientação do Prof. Dr. Emerson Pedrino.

## Autores
* Ivan Fernando Rizzi Villalba
* Maykon dos Santos Gonçalves
* Nicole Correa Ramos
* Nicolas Queiroz Bertozzo

---

## Estrutura do Projeto

O repositório está organizado em quatro práticas principais, abrangendo desde simulações de algoritmos até a implementação de arquiteturas complexas em FPGA.

### Prática 1: Cálculo de Pi (Monte Carlo e Leibniz)
Esta prática focou na exploração de paralelização e vetorização de operações matemáticas básicas para o cálculo da constante $\pi$.
* **Métodos:** Monte Carlo (amostragem aleatória) e Série de Leibniz (séries infinitas).
* **Ferramentas:** Octave e Python.
* **Objetivo:** Analisar o speedup ao processar grandes volumes de dados simultaneamente.

### Prática 2: Processamento Digital de Imagens em FPGA
Implementação de filtros de imagem em hardware utilizando FPGA, com exibição dos resultados em tempo real.
* **Filtros Implementados:** 
    * Remoção de ruído "Sal e Pimenta".
    * Detecção de bordas.
* Utilização de saída VGA.
> **Nota:** O módulo de sincronização **VGA (VGA_SYNC)** utilizado nesta prática foi fornecido pelo Professor Emerson Pedrino.

### Prática 3: Game of Life (Conway) em FPGA
Implementação do autômato celular Game of Life do matemático John Conway em hardware utilizando FPGA.
* **Funcionamento:** O sistema processa as regras de sobrevivência e nascimento de células em uma grade, atualizando o estado sequencialmente e exibindo-o, aprobeitando a estrutura de kernel da prática 2.
* Foi utilizada de saída VGA para visualização da evolução das células.
> **Nota:** O módulo de sincronização **VGA (VGA_SYNC)** utilizado nesta prática foi fornecido pelo Professor Emerson Pedrino.

### Prática 4: Roteador NoC (Network on Chip)
Desenvolvimento de uma arquitetura de rede em chip para processamento distribuído.
* **Topologia:** Mesh 4x4 (16 processadores).
* **Algoritmo de Roteamento:** Roteamento Estático XY.
* **Protocolo:** Pacotes de 7 bits contendo dados de pixel, coordenadas de destino e tipo de operação.
* **Objetivo:** Permitir a comunicação entre múltiplos núcleos de processamento (PEs) para filtragem paralela de regiões da imagem.

---

## Requisitos e Ferramentas
* **Simulações:** Octave, Python 3.x.
* **Hardware:** Intel/Altera Quartus (para projetos em FPGA).
* **Linguagens de Descrição de Hardware:** Verilog (a nossa implementação) e VHDL (VGA).


