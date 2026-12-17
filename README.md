# SFC26 2.3.0 — candidata semanal (reconstrução)

Este repositório arquiva a candidata Android 2.3.0, o conteúdo reconstruído disponível e os materiais específicos desta versão.

> **Origem do código:** não foi localizado o projeto Android Studio/Gradle original. A árvore em `.scratch-decode/` é uma reconstrução Apktool/decompilada a partir de APKs (inclui Smali, não fontes Java/Kotlin originais). Ela não é o projeto original e não deve ser apresentada como fonte Android integral ou build reproduzível.

## APK

- Arquivo: [`dist/SFC26-2.3.0-weekly-candidate-new-key-clean-install.apk`](dist/SFC26-2.3.0-weekly-candidate-new-key-clean-install.apk)
- Versão: `2.3.0` (`versionCode 21`), pacote `br.com.sfc26.melhorado`
- SHA-256: `892a757adbf8baa0ff0324d3ca76c4af7281def775972f298e63d6388819d596`
- Esta candidata foi assinada com uma chave nova e serve para **instalação limpa**, não para atualizar por cima uma instalação assinada com a chave anterior.

A keystore, senha, arquivos `.idsig` e outros segredos não estão incluídos. Para assinar builds futuros, a chave correspondente precisa ser gerenciada separadamente e com segurança.

## Conteúdo

- `.scratch-decode/v2.3.0-weekly-candidate/`: árvore Apktool reconstruída da candidata 2.3.0: manifesto, configuração Apktool, assets (incluindo `assets/index.html`), recursos e Smali.
- `.scratch-decode/v2.2.4-qa12/`: base Apktool usada pelo script para aplicar o ciclo semanal da 2.3.0; também é reconstruída/decompilada.
- `integration/apply_2_3_0_weekly_cycle.py`: script que aplica o patch do calendário semanal, treino e contraplanejamento à base 2.2.4 QA12 e define a versão 2.3.0.
- `integration/test_2_3_0_weekly_cycle_playwright.py`: teste de fluxo e layout da versão candidata.
- `audio/`: cópias dos quatro arquivos de áudio usados pelo jogo.
- `dist/`: APK candidata selecionada.

Os assets da árvore incluem os avisos de terceiros presentes na reconstrução. O pacote não contém builds intermediários, APKs de outras versões, keystores ou arquivos de senha.

## Sobre a reconstrução

O script de integração e o teste registram parte do processo e dos comportamentos da candidata. A versão publicada da APK foi validada com assinatura Android; o teste Playwright disponível exercita a carreira semanal, as três sessões de treino, a recuperação, a data da partida e o encaixe em landscape. Não foi encontrado um relatório final de QA 2.3.0.
