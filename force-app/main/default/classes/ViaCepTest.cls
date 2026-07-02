@isTest
public class ViaCepTest 
{
    @isTest
    static void testGetEnderecoByCEP_Sucess() 
    {
		Test.setMock(
            HttpCalloutMock.class,
            new ViaCepMock(
                200,
                '{"cep":"01310-100",' +
                '"logradouro":"Avenida Paulista",' +
                '"bairro":"Bela Vista",' +
                '"localidade":"São Paulo",' +
                '"uf":"SP"}'
            )
        );
        
        Test.startTest();
        
        ViaCepWrapper.ViaCepResponse response =
            ViaCepService.getEnderecoByCEP('01310-100');
        
        Test.stopTest();
        
        System.assertNotEquals(null, response);
        
        System.assertEquals(
            '01310-100',
            response.cep
        );
        
        System.assertEquals(
            'Avenida Paulista',
            response.logradouro
        );
        
        System.assertEquals(
            'São Paulo',
            response.localidade
        );
        
        System.assertEquals(
            'SP',
            response.uf
        );        
    }
    
    @isTest
    static void testGetEnderecoByCEP_StatusDiferenteDe200() {
        Test.setMock(
            HttpCalloutMock.class,
            new ViaCepMock(
                400,
                'Bad Request'
            )
        );

        Test.startTest();

        ViaCepWrapper.ViaCepResponse response =
            ViaCepService.getEnderecoByCEP('01310-100');

        Test.stopTest();

        System.assertEquals(
            null,
            response
        );
    }
    
    @isTest
    static void testGetEnderecoByCEP_Exception() {

        Test.setMock(
        	HttpCalloutMock.class,
        	new ViaCepMock(true)
    	);

        Test.startTest();

        ViaCepWrapper.ViaCepResponse response =
            ViaCepService.getEnderecoByCEP('01310-100');

        Test.stopTest();

        System.assertEquals(
            null,
            response
        );
    }
    
    @isTest
    static void testGetEnderecoByCEP_CepNulo() {

        Test.startTest();

        ViaCepWrapper.ViaCepResponse response =
            ViaCepService.getEnderecoByCEP(null);

        Test.stopTest();

        System.assertEquals(
            null,
            response
        );
    }
    
    @isTest
    static void testGetEnderecoByCEP_CepInvalido() {

        Test.startTest();

        ViaCepWrapper.ViaCepResponse response =
            ViaCepService.getEnderecoByCEP('123');

        Test.stopTest();

        System.assertEquals(
            null,
            response
        );
    }
    
    @isTest
    static void testAtualizarContaEndereco_Sucesso()
    {
        Account acc = new Account(
            Name = 'Empresa Teste'
        );
    
        insert acc;
    
        Test.startTest();
    
        ViaCepService.atualizarContaEndereco(
            acc.Id,
            '01310-100',
            'Avenida Paulista',
            'Bela Vista',
            'São Paulo',
            'São Paulo',
            'Sudeste',
            'de 612 a 1510 - lado par'
        );
    
        Test.stopTest();
    
        Account contaAtualizada = [
            SELECT CEP__c,
                   Rua__c,
                   Bairro__c,
                   Cidade__c,
                   Estado__c,
                   Regiao__c,
                   Complemento__c
            FROM Account
            WHERE Id = :acc.Id
        ];
    
        System.assertEquals(
            '01310-100',
            contaAtualizada.CEP__c
        );
    
        System.assertEquals(
            'Avenida Paulista',
            contaAtualizada.Rua__c
        );
    
        System.assertEquals(
            'Bela Vista',
            contaAtualizada.Bairro__c
        );
    
        System.assertEquals(
            'São Paulo',
            contaAtualizada.Cidade__c
        );
    
        System.assertEquals(
            'São Paulo',
            contaAtualizada.Estado__c
        );
    
        System.assertEquals(
            'Sudeste',
            contaAtualizada.Regiao__c
        );
    
        System.assertEquals(
            'de 612 a 1510 - lado par',
            contaAtualizada.Complemento__c
        );
    }
}