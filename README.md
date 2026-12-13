# Prime TV Prime BR (GitHub Cloud APK + Android App)

Projeto pronto para subir no **GitHub** e gerar o **APK na nuvem** automaticamente via **GitHub Actions**, com:
- **Nome do aplicativo:** `Prime TV Prime BR`
- **Logo:** Cachorro Caramelo com fundo preto (`ic_launcher_background.xml` + `ic_launcher_foreground.xml`)
- **Motor Anti-Bloqueio Nativo (`AndroidNativeBridge`):** Faz requisições HTTP/HTTPS direto pela camada Java nativa (`HttpURLConnection`) com suporte a redirecionamentos, SSL permissivo, `usesCleartextTraffic="true"` e User-Agent configurável (`IPTV Smarters`, `VLC`, `ExoPlayer`), evitando bloqueios de CORS ou domínio em listas **M3U / M3U8 / Xtream Codes**.
- **Interface das fotos:** Player ao vivo com controles de zapping (`★ Favorito`, `▲/▼`, `● Gravar`, `ⓘ Info`), seleção de `Audio` e `Subtitles`, tela `Home` com categorias (`1. LIVE TV`, `2. POPULAR MOVIES`, `3. TRENDING SERIES`, `4. FOR KIDS & FAMILY`), aba `TV Guide (EPG)`, `Recordings`, `Search` e `Profile`.

## Como gerar o APK na nuvem pelo GitHub
1. Extraia o arquivo `PrimeTVPrimeBR-github.zip`.
2. Crie um repositório no GitHub e envie todos os arquivos da pasta `PrimeTVPrimeBR` (incluindo a pasta oculta `.github/workflows/build-apk.yml`).
3. No GitHub, abra a aba **Actions**, clique no workflow **Build Prime TV Prime BR APK** e aguarde a conclusão.
4. Baixe o artefato **`Prime-TV-Prime-BR-APK`** com o `.apk` pronto para instalar no celular ou Android TV.
