*** Settings ***
Documentation     Nesta pasta vamos configurar as keywords (ações/palavras chave) que serão utilizadas nos testes.

#Esta linha chamada Library importa as bibliotecas que irei utilizar no meu projeto.
#Neste caso de projeto estou utilizando a biblioteca Browser, pois é focada em interações com o navegador web
Library           Browser

#Esta linha chamada resource importa variáveis de outro arquivo
#Neste caso, estou importando as variáveis do arquivo config.robot, que são referentes a url, navegador, timeout e headless
Resource          ../../variables/config.robot

***Keywords***

Abrir Navegador
#Esta documentation é uma descrição da keyword faz
    [Documentation]    Esta keyword abre o navegador e vai até a url do site
    
    #Abre um navegador, utilizando as variáveis que definimos no arquivo config.robot 
    New Browser    ${BROWSER}    headless=${HEADLESS}
    #Abre uma nova aba no navegador e vai até o site/url que foi definido na variável
    New Page    ${URL_BASE}
    #Define o tempo de espera na tela, para o robot encontrar o elemento que terá interação
    Set Browser Timeout    ${TIMEOUT}


Fechar Navegador
    [Documentation]    Esta keyword fecha o navegador do teste
    
    Close Browser

