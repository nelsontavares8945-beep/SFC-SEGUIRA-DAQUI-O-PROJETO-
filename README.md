# SFC26 — versão atual 2.3.1

## Baixar

**[Baixar a versão atual da APK](dist/SFC26-latest.apk)** — este caminho aponta para a versão mais recente publicada neste repositório.

- [APK versionada SFC26 2.3.1](dist/SFC26-2.3.1-mobile-fullscreen-candidate.apk)
- [Snapshot da reconstrução 2.3.1 (ZIP)](snapshots/SFC26-2.3.1-candidate-reconstruction-snapshot.zip)

A APK atual é a candidata mobile fullscreen `2.3.1`, `versionCode 22`, pacote `br.com.sfc26.melhorado`. SHA-256: `d5871409b8867bacbb2c3a7b433343c65477090cd6c09d9b913f6b138bdcfe85`.

## Atualizar a instalação

A APK 2.3.1 tem o **mesmo certificado de assinatura** da 2.3.0 e um `versionCode` maior (22, contra 21). Portanto, a 2.3.1 pode ser instalada por cima da 2.3.0 pelo Android, sem remover a instalação anterior. O certificado SHA-256 compartilhado é `62a87fe273e7d7c7c0336bdd17de7b28e040203dbe1cfd2ccf3cf62090e860b8`.

A 2.3.0 continua guardada em `dist/` como versão histórica. Em futuras atualizações, o caminho `dist/SFC26-latest.apk` será substituído pela APK nova e as APKs versionadas anteriores continuarão arquivadas.

## Conteúdo e origem

- `dist/SFC26-latest.apk`: atalho estável para baixar a versão atual.
- `dist/SFC26-2.3.1-mobile-fullscreen-candidate.apk`: APK versionada 2.3.1.
- `snapshots/SFC26-2.3.1-candidate-reconstruction-snapshot.zip`: snapshot específico da 2.3.1, com APK, árvore reconstruída, scripts de integração/teste e imagens de prévia.
- `.scratch-decode/v2.3.0-weekly-candidate/`: reconstrução Apktool da APK 2.3.0.
- `.scratch-decode/v2.2.4-qa12/`: base reconstruída usada para aplicar o ciclo semanal 2.3.0.
- `integration/`: script de integração e teste Playwright da versão 2.3.0.
- `audio/`: quatro arquivos de áudio usados pelo jogo.
- `SHA256SUMS`: hashes SHA-256 dos arquivos publicados.

A 2.3.1 reúne calendário semanal, treino e recuperação, adaptação tática da IA e layout mobile em landscape. O snapshot foi decodificado de APK com Apktool; **não é o projeto Android Studio/Gradle original** e não contém as fontes Java/Kotlin originais nem garante uma compilação reproduzível.

Nenhuma keystore, senha ou outro segredo está incluído no repositório. A APK 2.2.4 anterior usava outra assinatura; a compatibilidade de atualização confirmada aqui é da 2.3.0 para a 2.3.1.
