# 🚀 Projeto Busca CEP - Consulta e Atualização de Endereços

Este projeto apresenta uma integração entre o Salesforce e a API pública ViaCEP, utilizando Apex para o consumo de serviços REST e Lightning Web Components (LWC) para a construção da interface. A aplicação permite consultar um endereço a partir de um CEP, exibir as informações retornadas pela API e atualizar, de forma opcional, os campos de endereço de um registro de Account.

## ✨ Funcionalidades

-  Consulta de endereços a partir de um CEP
-  Exibição das informações retornadas no componente
-  Atualização opcional dos campos de endereço da Account
-  Validação do CEP antes da consulta
-  Integração com serviço REST externo
-  Mapeamento da resposta JSON utilizando Wrapper Classes

## 🛠️ Tecnologias utilizadas

- Salesforce
- Apex
- JavaScript
- Lightning Web Components (LWC)
- HTML/CSS
- REST API
- HTTP Callout
- JSON Deserialize
- Wrapper Classes
- Mock e Test Classes
- SOQL

## 📂 Estrutura do projeto

```
force-app/
└── main/
    └── default/
        ├── classes/
        │   ├── ViaCepService.cls
        │   ├── ViaCepWrapper.cls
        │   ├── ViaCepMock.cls
        │   └── ViaCepTest.cls
        │
        ├── lwc/
        │   └── buscaCEP/
```

## ⚙️ Como funciona

1. O usuário informa um CEP válido em um input de busca dentro do componente.
2. O componente LWC envia a requisição para uma classe Apex.
3. A classe Apex realiza um HTTP Callout para a API ViaCEP.
4. A resposta JSON é convertida em um objeto Apex utilizando Wrapper Classes.
5. O endereço é exibido no componente.
6. O usuário pode atualizar os campos de endereço do objeto Account caso prefira.

## 📸 Demonstração

### Tela Account

![Tela Account](docs/Inicio.png)

### Consulta do CEP

![Consulta do CEP](docs/busca-cep.png)

### Campos Atualizados

![Campos Atualizados](docs/atualizacao-campos.png)

## 🌐 API utilizada

ViaCEP:
https://viacep.com.br/

## 👨‍💻 Autor
Cristiano Faria Mota <br>
Linkedin: www.linkedin.com/in/cristiano-faria-mota-05896a39b <br>
Perfil Trailblazer: www.salesforce.com/trailblazer/cristianomota
