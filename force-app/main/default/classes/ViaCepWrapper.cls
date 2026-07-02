public with sharing class ViaCepWrapper 
{
    public class ViaCepResponse
    {
        @AuraEnabled public String cep;
        @AuraEnabled public String logradouro;
        @AuraEnabled public String complemento;
        @AuraEnabled public String bairro;
        @AuraEnabled public String localidade;
        @AuraEnabled public String uf;
        @AuraEnabled public String estado;
        @AuraEnabled public String regiao;
        @AuraEnabled public Boolean erro;
    }
}