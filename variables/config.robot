*** Settings    ***
Documentation    Arquivo de configurações globais dos projetos

*** Variables    ***
#Aqui definimos "apelidos" para valores que usamos muitas vezes no projeto, para facilitar a manutenção.



${URL_BASE}    https://www.saucedemo.com/
#URL BASE é um atalho sempre que usar URL BASE o robot vai entender que é a url que passamos na variável acima.

${BROWSER}    chromium
# chorme = navegador do google, firefox = navegador da mozilla, edge = navegador da microsoft, safari = navegador da apple.

${HEADLESS}    False 
#False = abre o navegador, True = não abre o navegador, roda em background.

${TIMEOUT}     40s
#Timeout é o tempo que o robot vai esperar para encontrar um elemento na tela, se não encontrar dentro do tempo, ele vai dar erro
#Timeout é o tempo de espera até a falha (ex. comentário de cima)