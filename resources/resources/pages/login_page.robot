***Settings ***
Documentation     Page de login armazena os elementos da interação na tela de login
Library           Browser

***Variables***
${input_username}    id=user-name
${input_password}    xpath=//input[@id="password"]
${btn_login}         xpath=//input[@data-test="login-button"]
${tit_homepage}      xpath=//span[@data-test="title"]
${msg_error}         css=[data-test="error"]


***Keywords***

Preencher campo de usuário
    [Documentation]    Digita o nome do usuário no campo username
    [Arguments]    ${username}


    Fill Text    ${input_username}    ${username}

Preencher campo de senha
    [Documentation]    Digita a senha do usuário no campo password
    [Arguments]    ${password}

    Fill Text    ${input_password}    ${password}

Clicar no botão de login
    [Documentation]    Essa keyword executa a ação de clique no botão de login

    Click    ${btn_login}

Validar se o login foi efetuado com sucesso
    [Documentation]    Essa keyword verifica o título da página inicial/area logada, para garantir que o login foi feito com sucesso

    Wait For Elements State    ${tit_homepage}    visible    ${TIMEOUT}

Validar mensagem de erro
    [Documentation]    Essa keyword calida se as mensagens de erro na tela de login são condizentes
    [Arguments]         ${mensagem_esperada}
    Get Text    ${msg_error}    ==  ${mensagem_esperada}
    