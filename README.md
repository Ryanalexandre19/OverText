# OverText

Aplicativo de tradução periódica do texto visível no monitor principal do Windows 11. Usa um modelo da API da OpenAI com suporte a imagens e mostra a tradução num painel flutuante.

## Criar o instalador no Windows 11

1. Instale Python 3.11 ou mais recente e Inno Setup 6.
2. Extraia esta pasta no computador Windows.
3. Execute `build_windows.bat`. O executável será criado em `dist\OverText.exe`.
4. Abra `installer.iss` no Inno Setup e clique em **Compile**. O instalador ficará em `installer-output\OverText-Setup.exe`.

O instalador pode ser executado em outros computadores Windows 11 x64 sem instalar Python. O primeiro build requer internet para baixar as dependências.

## Usar

1. Abra o OverText, cole sua chave da API, escolha um modelo com visão, idioma e frequência.
2. Clique em **Iniciar tradução**. Minimize a janela de controle para que o conteúdo atrás dela possa ser capturado.
3. Arraste o painel de tradução para posicioná-lo. Clique em **Parar** para pausar.

Cada captura de tela do monitor principal é enviada à API para leitura e tradução. Isso pode gerar custos de API. A chave fica apenas na memória do processo e não é salva em arquivo. As capturas não são gravadas localmente. Conteúdo protegido por DRM ou algumas janelas seguras pode aparecer preto.

## Privacidade e configuração

- A imagem do monitor principal vai para a API da OpenAI, portanto use apenas quando estiver confortável em enviar o conteúdo visível da tela.
- A chave não é persistida pelo aplicativo. Fechar o OverText a apaga da memória do app.
- Intervalos de captura: 2 a 60 segundos. Aumente o intervalo para reduzir chamadas e uso da API.
- O modelo inicial é `gpt-4.1-mini`; modelos, acesso e preços dependem da conta e podem mudar.
