# 🌤️ Sistema de Clima Real - FiveM (by GrK)

Um script de alta imersão para FiveM que sincroniza o clima do seu servidor com o clima em tempo real de qualquer cidade do mundo, utilizando a API do OpenWeatherMap.

Desenvolvido com foco em roleplay realista, o sistema conta com uma interface (NUI) moderna, limpa e funcional, permitindo que administradores alterem a cidade e a frequência de atualização de dentro do jogo, sem a necessidade de reiniciar o script.

---

## ✨ Recursos

* **Sincronização em Tempo Real:** Traz o clima exato de cidades reais direto para o `GlobalState.Weather` do servidor.
* **Painel NUI Moderno:** Interface in-game elegante com suporte a pesquisa de cidades.
* **Autocomplete de Cidades:** Integração com a Geo API do OpenWeatherMap para buscar nomes de cidades, estados e países enquanto você digita.
* **Configuração Dinâmica:** Altere a cidade alvo e o intervalo de atualização (de 5 a 180 minutos) diretamente pelo painel.
* **Mapeamento de Climas:** Tradução automática dos dados meteorológicos reais (ex: *Thunderstorm*, *Drizzle*) para os climas nativos do GTA V (ex: *THUNDER*, *CLEARING*).

---

## 📋 Pré-requisitos

1. **OpenWeatherMap API Key:** Você precisará de uma chave de API gratuita. 
   * Crie uma conta em [OpenWeatherMap](https://openweathermap.org/api) e gere sua chave (o plano gratuito suporta até 1.000 requisições por dia).
2. **Framework (vRP):** O script original utiliza o sistema de grupos do **vRP** para bloquear o comando `/clima` apenas para a permissão `"Admin"`. 
   * *Nota: Se você utiliza QBCore, ESX ou Creative, basta alterar a verificação de permissão no arquivo `server.lua`.*

---

## 🚀 Instalação

1. Faça o download do repositório e extraia os arquivos.
2. Renomeie a pasta para `clima` (ou o nome de sua preferência, desde que seja o mesmo configurado no seu servidor).
3. Abra o arquivo `config.lua` e insira a sua chave de API:
   ```lua
   Config.APIKey = "COLE_SUA_CHAVE_AQUI"
Adicione o resource no seu server.cfg:

Plaintext
ensure clima
⚙️ Configuração Adicional (config.lua)
No arquivo de configuração, você pode definir as variáveis padrão antes do servidor iniciar:

Config.DefaultCity: A cidade inicial (ex: "São Paulo, BR" ou "London, GB").

Config.DefaultInterval: O tempo (em minutos) entre cada verificação na API (padrão: 30 minutos).

Config.WeatherMap: A tabela que traduz os climas da API para os climas do GTA V.

💻 Comandos
/clima - Abre o painel NUI de gerenciamento climático. (Restrito a administradores).

🛠️ Tecnologias Utilizadas
Lua: Lógica Client/Server e chamadas de API (PerformHttpRequest).

HTML/CSS/JS: Estrutura, estilização avançada (Dark Mode + Gradients) e comunicação NUI.

OpenWeatherMap API: Dados meteorológicos e de geolocalização.

Desenvolvido por GrK ⚡
