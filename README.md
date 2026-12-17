# SFC26 — versão atual 2.3.2

## Baixar

**[Baixar a APK da versão mais recente](https://github.com/nelsontavares8945-beep/SFC-SEGUIRA-DAQUI-O-PROJETO-/releases/latest/download/SFC26-latest.apk)** — este link acompanha a release marcada como mais recente.

- [APK versionada SFC26 2.3.2](dist/SFC26-2.3.2-mobile-fullscreen-candidate.apk)
- [Snapshot da reconstrução 2.3.2 (ZIP)](snapshots/SFC26-2.3.2-github-snapshot.zip)

A APK atual é a candidata mobile fullscreen `2.3.2`, `versionCode 23`, pacote `br.com.sfc26.melhorado`. SHA-256: `d618d204aa8bbd33e507f383206c25e4d1400dc57d83a5bda3251838f494e1f0`.

## Atualizar a instalação

A APK 2.3.2 tem o **mesmo certificado de assinatura** da 2.3.1 e um `versionCode` maior (23, contra 22). Portanto, a 2.3.2 pode ser instalada por cima da 2.3.1 pelo Android, sem remover a instalação anterior. O certificado SHA-256 compartilhado é `62a87fe273e7d7c7c0336bdd17de7b28e040203dbe1cfd2ccf3cf62090e860b8`.

A 2.3.1 e a 2.3.0 permanecem guardadas como versões históricas; seus arquivos e releases não foram removidos. Em futuras atualizações, o caminho `dist/SFC26-latest.apk` e o asset `SFC26-latest.apk` da release mais recente serão atualizados, mantendo as APKs versionadas anteriores no repositório.

## Conteúdo e origem

- `dist/SFC26-latest.apk`: cópia estável da APK atual no repositório.
- `dist/SFC26-2.3.2-mobile-fullscreen-candidate.apk`: APK versionada 2.3.2.
- `snapshots/SFC26-2.3.2-github-snapshot.zip`: snapshot específico da 2.3.2, com APK, árvore reconstruída, scripts de integração/teste e imagens de prévia.
- `dist/SFC26-2.3.1-mobile-fullscreen-candidate.apk` e `snapshots/SFC26-2.3.1-candidate-reconstruction-snapshot.zip`: APK e snapshot históricos da 2.3.1.
- `dist/SFC26-2.3.0-weekly-candidate-new-key-clean-install.apk`: APK histórica da 2.3.0.
- `.scratch-decode/v2.3.0-weekly-candidate/`: reconstrução Apktool da APK 2.3.0.
- `.scratch-decode/v2.2.4-qa12/`: base reconstruída usada no ciclo semanal 2.3.0.
- `integration/` e `audio/`: materiais de integração e áudio incluídos no pacote original da 2.3.0; os scripts atualizados das versões seguintes estão nos snapshots ZIP correspondentes.
- `SHA256SUMS`: hashes SHA-256 dos arquivos publicados.

A 2.3.2 traz refinamentos de tela cheia, tela inicial compacta, agenda de preparação de sete dias, treino/recuperação, contraplanificação da IA e telas internas alinhadas. O README dentro do snapshot registra QA visual e funcional em 1512×720 e 740×360. A árvore foi decodificada de APK com Apktool; **não é o projeto Android Studio/Gradle original**, não contém as fontes Java/Kotlin originais e não garante uma compilação reproduzível.

Nenhuma keystore, senha, token ou outro segredo está incluído no repositório. A compatibilidade de atualização confirmada aqui é da 2.3.1 para a 2.3.2.
