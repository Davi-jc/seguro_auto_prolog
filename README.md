# 🧠 Sistema Especialista – Triagem de Chamados: Seguro Auto Simples

## 👨‍💻 Autores
- **Davi Jefferson Chiquetti**
- **Marcus Andre Geacomo Demarchi**

- @Davi-jc
- @MarcuseDemarchi

## 📁 Estrutura de pastas
```
seguro_auto/
  src/
    main.pl
    kb.pl
    rules.pl
    ui.pl
    explain.pl
  README.md
```

## 📘 Descrição do projeto
O sistema especialista **Seguro Auto Simples** foi desenvolvido em **Prolog (SWI-Prolog)** com o objetivo de simular o processo de **triagem e decisão de propostas de seguro automotivo**.  
O programa avalia as respostas do usuário e determina o **tipo de seguro** recomendado, além de indicar **risco e valor estimado da apólice** com base em regras lógicas predefinidas.

## ⚙️ Tecnologias utilizadas
- **Linguagem:** Prolog  
- **Ambiente:** SWI-Prolog  
- **Paradigma:** Programação lógica / Base de conhecimento

## ▶️ Como executar
1. **Baixe e instale** o [SWI-Prolog](https://www.swi-prolog.org/Download.html).  
2. No **Prompt de Comando (cmd)**:
   ```bash
   cd "C:\Users\<seu_usuario>\<sua_pasta>"
   swipl src/main.pl
   ```
3. O sistema será iniciado automaticamente:
   ```
   === Sistema Especialista - Triagem de Chamados de TI ===
   Desenvolvido por: Davi Jefferson Chiquetti e Marcus Andre Geacomo Demarchi

   1) Executar análise
   2) Sair
   >
   ```
4. Escolha a opção **1** e preencha as respostas (ex: tipo de carro, idade do motorista, garagem, histórico de acidentes, etc).

## 🧩 Exemplo de teste E2E

**Contexto:**  
"Cliente com carro popular 2020, usa diariamente para ir ao trabalho, sem garagem, motorista com 3 anos de habilitação e um sinistro anterior."

**Passo a passo no terminal:**
```
?- ['src/main.pl'].
?- start.
> 1
Tipo de veículo: popular.
Ano do veículo: 2020.
Usa diariamente? s
Possui garagem? n
Motorista tem mais de 2 anos de CNH? s
Já teve sinistro anterior? s
```

**Bloco de explicação exibido:**
```
[Explicacao]
- Veículo: popular (2020)
- Uso diário: sim | Garagem: não | Sinistro anterior: sim
- Risco estimado: médio
- Categoria de seguro recomendada: cobertura básica
- Valor médio da apólice: R$ 2.400
```

**Resultado esperado:**
```
RESULTADO: resultado(risco(medio), categoria(basica), valor_apolice(2400))
```

**Conclusão:**  
O sistema classificou corretamente o perfil como **risco médio**, recomendando **cobertura básica** com valor aproximado de **R$ 2.400**, considerando o uso diário e ausência de garagem.