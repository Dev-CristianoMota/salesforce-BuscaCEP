public with sharing class ViaCepService 
{
    @AuraEnabled(cacheable=true)
    public static ViaCepWrapper.ViaCepResponse getEnderecoByCEP(String cep) 
    {
        if (String.isBlank(cep)) {
            return null;
        }

        cep = cep.replaceAll('[^0-9]', '');

        if (cep.length() != 8) {
            return null;
        }
        
        Http http = new Http();

        HttpRequest req = new HttpRequest();
            req.setMethod('GET');
            req.setEndpoint(
                'https://viacep.com.br/ws/' +
                cep.replace('-', '') +
                '/json/'
            );

        Integer statusCode;
        HttpResponse res;

        try 
        {
            res = http.send(req);
            statusCode = res.getStatusCode();
            System.debug('Response Status: ' + statusCode);
            System.debug('Response Body: ' + res.getBody());
            
            if(statusCode == 200)
            {
                ViaCepWrapper.ViaCepResponse response = (ViaCepWrapper.ViaCepResponse)JSON.deserialize(
                        res.getBody(),
                        ViaCepWrapper.ViaCepResponse.class
                    );
                
                if (response.erro == true) 
                {
                    return null;
                }

                return response;
            }
            else 
            {
                return null;
            }

        } catch (Exception e) 
        {
            System.debug('Falha na busca de dados: ' + e.getMessage());
            statusCode = 400; // Bad Request Error API
            return null;
        }        
    }

    @AuraEnabled(cacheable=false)
    public static void atualizarContaEndereco(Id recordId, String cep, String logradouro, String bairro, String cidade, String uf, String regiao, String complemento) 
    {
        if (String.isBlank(cep) || String.isBlank(logradouro) || String.isBlank(bairro) || String.isBlank(cidade) || String.isBlank(uf) || String.isBlank(regiao) || String.isBlank(complemento)) {
            throw new AuraHandledException('Todos os campos de endereço devem ser preenchidos.');
        }

        try
        {
            Account acc = [SELECT Id, Rua__c, Bairro__c, Cidade__c, Estado__c, Regiao__c, Complemento__c FROM Account WHERE Id = :recordId LIMIT 1];
            acc.CEP__c = cep;
            acc.Rua__c = logradouro;
            acc.Bairro__c = bairro;
            acc.Cidade__c = cidade;
            acc.Estado__c = uf;
            acc.Regiao__c = regiao;
            acc.Complemento__c = complemento;

            update acc;
        }
        catch (Exception e) 
        {
            throw new AuraHandledException('Falha ao atualizar o endereço da conta: ' + e.getMessage());
        }
    }
}