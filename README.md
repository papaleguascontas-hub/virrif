# Navegador Camera Virtual - Privado v2.0

Um navegador Electron com câmera virtual V6, privacidade total, proxy integrado e abas isoladas.

## 🚀 Características Principais

- **Câmera Virtual V6**: Injeta câmera virtual com bypass de hardware (Socure)
- **Privacidade Total**: Sem rastreio, bloqueio de trackers, anti-fingerprinting
- **Proxy Integrado**: Configurado com IP 74.81.81.81:823
- **Abas Privadas Isoladas**: Cada aba tem sua própria sessão, cookies e cache
- **Interface Moderna**: Design compacto, responsivo e sem cortes
- **Múltiplos Perfis**: iPhone, iPad, Pixel, Samsung, Motorola, Desktop

## 📋 Requisitos

- Windows 10+ ou Linux/Mac
- Node.js 14+
- npm ou yarn

## 🔧 Instalação

### Windows

1. Extraia o arquivo ZIP
2. Abra o prompt de comando na pasta do projeto
3. Execute: `instalar_windows.bat`
4. Aguarde a instalação das dependências

### Linux/Mac

```bash
npm install
npm start
```

## ▶️ Como Usar

### Iniciar o Navegador

**Windows:**
- Execute `iniciar_windows.bat` ou `npm start`

**Linux/Mac:**
```bash
npm start
```

### Usar a Câmera Virtual

1. Clique no botão **"+ Nova Aba"** para criar uma aba privada
2. Navegue para um site que use câmera (ex: webcamtests.com, Google Meet, Discord)
3. Quando solicitada a permissão de câmera, clique **"Permitir"**
4. Na aba do site, clique no botão **"📂 CARREGAR"** que aparecerá no topo
5. Selecione um arquivo MP4 ou imagem
6. A câmera virtual será ativada automaticamente

### Configurar Dispositivo

1. No painel direito, selecione um dispositivo (iPhone, Pixel, Samsung, etc.)
2. Customize o User-Agent, dimensões e FPS conforme necessário
3. Clique em **"Aplicar"** para salvar as configurações

### Privacidade

- Cada aba é completamente isolada (sem cookies compartilhados)
- O proxy está sempre ativo (74.81.81.81:823)
- Rastreadores são bloqueados automaticamente
- Clique no botão **"🔒"** para alternar o proxy

## 📁 Estrutura do Projeto

```
navegador_camera_virtual/
├── src/
│   ├── main.js              # Processo principal do Electron
│   ├── preload.js           # Preload do renderer principal
│   ├── webview-preload.js   # Preload do webview (câmera + privacidade)
│   ├── shell.html           # Interface principal
│   ├── instalar_windows.bat # Script de instalação (Windows)
│   └── iniciar_windows.bat  # Script de inicialização (Windows)
├── package.json             # Dependências
└── README.md               # Este arquivo
```

## 🔐 Segurança & Privacidade

- **Sandbox habilitado**: Contexto isolado para cada webview
- **Bloqueio de rastreadores**: Google Analytics, Facebook, DoubleClick, etc.
- **Anti-fingerprinting**: Proteção contra identificação via Canvas/WebGL
- **WebRTC Leak Protection**: Impede vazamento do IP real
- **Proxy obrigatório**: Todas as requisições passam pelo proxy
- **Sessões isoladas**: Cada aba tem sua própria partition do Electron

## 🐛 Solução de Problemas

### "Script failed to execute" (GUEST_VIEW_MANAGER_CALL)

Este erro foi corrigido na versão 2.0. Se persistir:

1. Limpe a pasta `node_modules`: 
   - Windows: `rmdir /s node_modules`
   - Linux/Mac: `rm -rf node_modules`
2. Reinstale as dependências: `npm install`
3. Reinicie o navegador: `npm start`

### Câmera não funciona

1. Verifique se o arquivo MP4/imagem é válido
2. Tente um arquivo diferente
3. Abra o DevTools (botão 🔧) e verifique o console para erros
4. Verifique se o site permite câmera

### Proxy não está funcionando

1. Verifique a conexão com a internet
2. Verifique se o IP 74.81.81.81:823 está acessível
3. Clique em 🔒 para desativar e reativar o proxy

### Interface cortada ou bugada

1. Redimensione a janela do navegador
2. Feche e reabra o navegador
3. Limpe o cache: Delete a pasta `AppData\Local\navegador-camera-virtual` (Windows)

## 🛠️ Desenvolvimento

### Abrir DevTools

Clique no botão **"🔧"** na barra superior para abrir as ferramentas de desenvolvedor.

### Modificar Configurações de Câmera

Edite `src/webview-preload.js` para alterar:
- Dimensões da câmera (width, height)
- FPS (frames per second)
- Comportamento de privacidade

### Build para Distribuição

```bash
npm run dist
```

Isso criará um executável portável em `dist/`.

## 📝 Notas Importantes

- O proxy 74.81.81.81:823 deve estar ativo e acessível
- Cada aba cria uma nova sessão Electron (maior consumo de memória)
- A câmera virtual funciona melhor com arquivos MP4 H.264
- Alguns sites podem ter verificações adicionais de hardware

## 🔄 Changelog

### v2.0.0
- ✅ Corrigido erro de injeção GUEST_VIEW_MANAGER_CALL
- ✅ Nova interface compacta e moderna
- ✅ Sistema de abas privadas isoladas
- ✅ Proxy integrado e configurado
- ✅ Câmera virtual V6 estável
- ✅ Anti-rastreamento melhorado

### v1.0.0
- Versão inicial com câmera virtual básica

## 📞 Suporte

Para reportar bugs ou sugerir melhorias, entre em contato com o desenvolvedor.

## 📄 Licença

MIT License

---

**Versão:** 2.0.0  
**Última atualização:** 2026-05-13  
**Status:** ✅ Totalmente funcional
