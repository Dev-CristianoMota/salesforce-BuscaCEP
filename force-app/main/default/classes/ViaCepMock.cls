@isTest
global class ViaCepMock implements HttpCalloutMock 
{
    private Integer statusCode;
    private String responseBody;
    private Boolean throwException;

    public ViaCepMock(Integer statusCode, String responseBody) {
        this.statusCode = statusCode;
        this.responseBody = responseBody;
        this.throwException = false;
    }

    public ViaCepMock(Boolean throwException) {
        this.throwException = throwException;
    }

    global HttpResponse respond(HttpRequest req) {
		
        if(throwException){
            throw new CalloutException('Erro simulado');
        }
        
        HttpResponse res = new HttpResponse();
        
        res.setStatusCode(statusCode);
        res.setBody(responseBody);
        
        return res;
    }
}