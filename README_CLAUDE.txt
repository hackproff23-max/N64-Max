N64OID 7.2 - PACOTE DE ENGENHARIA REVERSA

OBJETIVO:
Analisar e modificar o emulador N64oid 7.2.

ESTRUTURA:
- AndroidManifest.xml: configurações Android.
- smali/: código Dalvik desmontado.
- res/: recursos e interfaces.
- assets/: configurações, cheats e arquivos internos.
- lib/: bibliotecas nativas.
- original/: arquivos originais preservados.
- apktool.yml: metadados do APKTool.

BIBLIOTECAS NATIVAS:
- libn64.so
- libn64-audio.so
- libn64-video.so
- libn64-input.so
- libmupen64plus-core.so
- libmupen64plus-rsp-hle.so

ARQUITETURA:
armeabi-v7a (ARM 32-bit).

IMPORTANTE:
O código em smali não é o Java original.
As bibliotecas .so contêm código nativo compilado.
Não presumir que todo o funcionamento esteja em Java.
Preservar compatibilidade e funcionalidades originais.

INSTRUÇÕES AO CLAUDE:
1. Examinar toda a estrutura antes de modificar.
2. Identificar a comunicação entre Java/Smali e bibliotecas nativas.
3. Analisar renderização, áudio, controles e desempenho.
4. Não remover funcionalidades sem autorização.
5. Documentar cada alteração.
6. Preservar as bibliotecas originais.
