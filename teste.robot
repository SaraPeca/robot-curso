** Settings **

Library  SeleniumLibrary


** Variables **
${URL_QAZANDO}  https://automationpratice.com.br/
${Browser}  chrome

${EMAIL_USUARIO_VALIDO}  teste@teste.com
${SENHA_USUARIO_VALIDO}  123456

** Keywords **

Abrir Site
    [Arguments]  ${URL}
    Open Browser  ${URL}  ${Browser}
    Esperar elemento  5

Clicar em login
    Click Element  xpath://a[@href='/login']

Preencher email
    [Arguments]  ${EMAIL_USUARIO}
    Input Text  id:user  ${EMAIL_USUARIO}

Preencher senha
    [Arguments]  ${SENHA_USUARIO}
    Input Text  id:password  ${SENHA_USUARIO}

Clicar em logar
    Click Element  id:btnLogin

Verificar mensagem de sucesso
    ${Mensagem}  Get Text  id:swal2-title
    ${Email_logado}  Get Text  id:swal2-html-container
    Should Be Equal As Strings  ${Mensagem}  Login realizado
    Should Be Equal As Strings  ${Email_logado}  Olá, ${EMAIL_USUARIO_VALIDO}
    Capture Page Screenshot

Verificar mensagem de email inválido
    Element Should Be Visible  xpath=//span[contains(text(),'E-mail inválido.')]
    Capture Page Screenshot

Verificar mensagem de senha inválida
    Element Text Should Be    //span[contains(@class, 'invalid_input') and contains(text(), 'Senha inválida.')]    Senha inválida.
    Capture Page Screenshot

Esperar elemento
    [Arguments]  ${tempo}
    Set Selenium Implicit Wait  ${tempo}s


** Test Cases **

Cenário 1: Acessando o site do Google
    [Tags]  Negativo
    Abrir Site  https://google.com.br
    Clicar em login
    Preencher email  email
    Preencher senha  12345678
    Clicar em logar

Cenário 2: Acessando o site da QAZANDO com usuário válido
    [Tags]  Positivo
    Abrir Site  ${URL_QAZANDO}
    Clicar em login
    Preencher email  ${EMAIL_USUARIO_VALIDO}
    Preencher senha  ${SENHA_USUARIO_VALIDO}
    Clicar em logar
    Verificar mensagem de sucesso

Cenário 3: Acessando o site da QAZANDO com email inválido
    [Tags]  Negativo
    Abrir Site  ${URL_QAZANDO}
    Clicar em login
    Preencher email  email
    Preencher senha  ${SENHA_USUARIO_VALIDO}
    Clicar em logar
    Verificar mensagem de email inválido

Cenário 4: Acessando o site da QAZANDO com senha inválida
    [Tags]  Negativo
    Abrir Site  ${URL_QAZANDO}
    Clicar em login
    Preencher email  ${EMAIL_USUARIO_VALIDO}
    Preencher senha  1
    Clicar em logar
    Verificar mensagem de senha inválida