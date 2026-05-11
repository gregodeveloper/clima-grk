Config = {}

-- ============================================================
--  SISTEMA DE CLIMA REAL - by GrK
-- ============================================================
--  Este script busca o clima real da cidade configurada
--  abaixo via API do OpenWeatherMap e aplica automaticamente
--  o clima correspondente no servidor via GlobalState.Weather.
--
--  O comando /clima (restrito a Admins) abre um painel NUI
--  onde é possível trocar a cidade e o intervalo de atualização
--  em tempo real, sem precisar restartar o resource.
-- ============================================================


-- ------------------------------------------------------------
--  CHAVE DA API - OpenWeatherMap
-- ------------------------------------------------------------
--  Crie sua conta gratuita em: https://openweathermap.org/api
--  Após criar, acesse "API Keys" no seu perfil e cole aqui.
--  O plano gratuito suporta até 1.000 chamadas/dia, mais que
--  suficiente para qualquer servidor.
-- ------------------------------------------------------------
Config.APIKey = "SUA CHAVE DE API AQUI"


-- ------------------------------------------------------------
--  CIDADE PADRÃO
-- ------------------------------------------------------------
--  Cidade que será usada ao iniciar o resource.
--  Formato recomendado: "Cidade, XX" onde XX é o código do
--  país (BR, US, PT, etc).
--  Exemplos: "Curitiba, BR" | "Sao Paulo, BR" | "London, GB"
--
--  Dica: você pode trocar a cidade a qualquer momento pelo
--  painel in-game com o comando /clima (somente Admins).
-- ------------------------------------------------------------
Config.DefaultCity = "São Paulo, BR"


-- ------------------------------------------------------------
--  INTERVALO DE ATUALIZAÇÃO (em minutos)
-- ------------------------------------------------------------
--  De quantos em quantos minutos o script consulta a API
--  e atualiza o clima no servidor.
--  Mínimo recomendado: 5 minutos (para não exceder o limite
--  da API gratuita). Máximo configurável pelo painel: 180 min.
-- ------------------------------------------------------------
Config.DefaultInterval = 30


-- ------------------------------------------------------------
--  MAPEAMENTO DE CLIMA
-- ------------------------------------------------------------
--  Traduz os códigos de clima da API do OpenWeatherMap para
--  os climas aceitos pelo seu framework (vRP/qbCore/etc).
--  
--  Lado esquerdo  = nome retornado pela API (NÃO altere)
--  Lado direito   = clima aplicado no GlobalState.Weather
--
--  Climas disponíveis no GTA V:
--  CLEAR, CLOUDS, RAIN, CLEARING, THUNDER, SNOW,
--  FOGGY, SMOG, BLIZZARD, HALLOWEEN, OVERCAST, NEUTRAL
-- ------------------------------------------------------------
Config.WeatherMap = {
    ["Clear"]       = "CLEAR",
    ["Clouds"]      = "CLOUDS",
    ["Rain"]        = "RAIN",
    ["Drizzle"]     = "CLEARING",
    ["Thunderstorm"]= "THUNDER",
    ["Snow"]        = "SNOW",
    ["Mist"]        = "FOGGY",
    ["Fog"]         = "FOGGY",
    ["Haze"]        = "SMOG",
    ["Squall"]      = "BLIZZARD",
    ["Tornado"]     = "HALLOWEEN"
}