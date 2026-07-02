import { LightningElement, api } from 'lwc';
import { RefreshEvent } from 'lightning/refresh';
import getEnderecoByCEP from '@salesforce/apex/ViaCepService.getEnderecoByCEP';
import atualizarContaEndereco from '@salesforce/apex/ViaCepService.atualizarContaEndereco';

export default class BuscaCEP extends LightningElement 
{
    @api recordId;
    cep = '';
    logradouro = '';
    bairro = '';
    cidade = '';
    uf = '';
    estado = '';
    regiao = '';
    complemento = '';
    endereco = '';
    error = '';
    msgErro = '';

    handleCep(event) 
    {
        let value = event.target.value.replace(/\D/g, '');

        value = value.substring(0, 8);

        if (value.length > 5) {
            value = value.replace(
                /^(\d{5})(\d+)/,
                '$1-$2'
            );
        }

        this.cep = value;
        event.target.value = value;
    }

    async handleBuscarCEP()
    {
        this.endereco = undefined;
        this.error = undefined;

        if (!this.cep || this.cep.trim() === '' || this.cep.replace(/\D/g, '').length !== 8) {
            return;
        }

        try 
        {
            const result = await getEnderecoByCEP({
                cep: this.cep.replace(/\D/g, '')
            });

            if (result) 
            {
                this.endereco = result;
                this.error = false;
                this.msgErro = '';
            }
            else
            {
                this.endereco = undefined;
                this.error = true;
                this.msgErro = 'CEP não encontrado. Tente novamente.';
            }
        } 
        catch (error) 
        {
            this.error = true;
            this.msgErro = 'Ocorreu um erro ao buscar o CEP.';
            console.error(error);
        }
    }

    async handleAtualizarEndereco()
    {
        if (!this.endereco) 
        {
            return;
        }

        try
        {
            await atualizarContaEndereco({
                    recordId: this.recordId,
                    cep: this.endereco.cep,
                    logradouro: this.endereco.logradouro,
                    bairro: this.endereco.bairro,
                    cidade: this.endereco.localidade,
                    uf: this.endereco.estado,
                    regiao: this.endereco.regiao,
                    complemento: this.endereco.complemento
                });

            this.dispatchEvent(new RefreshEvent());
        }
        catch (error)
        {
            this.error = true;
            this.msgErro = 'Ocorreu um erro ao atualizar o endereço.';
            console.error(error);
        }
    }
}