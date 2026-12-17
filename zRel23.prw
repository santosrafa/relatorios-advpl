//Bibliotecas
#Include "TOTVS.ch"

/*/{Protheus.doc} User Function zRel23
Impressão térmica de etiqueta usando direto arquivo txt
@type  Function
@author Atilio
@since 11/12/2022
@obs Baseado no layout da pasta \xpto\arquivo.xyz
/*/

User Function zRel23()
    Local aArea     := FWGetArea()
    Local aPergs    := {}
	Local cPedido   := Space(TamSX3('C5_NUM')[1])
    
    //Adicionando os parametros do ParamBox
    aAdd(aPergs, {1, "Pedido",  cPedido,  "", ".T.", "SC5", ".T.", 80,  .F.}) // MV_PAR01
    
    //Se a pergunta for confirma, cria as definicoes do relatorio
    If ParamBox(aPergs, "Informe os parâmetros", , , , , , , , , .F., .F.)
         Processa({|| fMontaRel()}, "Processando...")
    EndIf
     
    FWRestArea(aArea)
Return

Static Function fMontaRel()
    Local lLinux     := GetRemoteType() == 2

    DbSelectArea("SC5")
    SC5->(DbSetOrder(1)) // C5_FILIAL + C5_NUM
    DbSelectArea("SA1")
    SA1->(DbSetOrder(1)) // A1_FILIAL + A1_COD + A1_LOJA
    DbSelectArea("SA4")
    SA4->(DbSetOrder(1)) // A4_FILIAL + A4_COD

    //Somente se conseguir posicionar no pedido
    If SC5->(MsSeek(FWxFilial("SC5") + MV_PAR01))
        
        //Monta o Rótulo
        cLin := "CT~~CD,~CC^~CT~" + CRLF
        cLin += "^XA~TA000~JSN^LT0^MNW^MTD^PON^PMN^LH0,0^JMA^PR4,4~SD15^JUS^LRN^CI0^XZ" + CRLF
        cLin += "^XA" + CRLF
        cLin += "^MMT" + CRLF
        cLin += "^PW799" + CRLF
        cLin += "^LL0639" + CRLF
        cLin += "^LS0" + CRLF
        cLin += "" + CRLF
        cLin += "^FX Box em volta dos dados" + CRLF
        cLin += "^FO16,17^GB767,604,4^FS" + CRLF
        cLin += "" + CRLF
        cLin += "^FX Remetente" + CRLF
        cLin += "^FT35,66^A0N,28,28^FB112,1,0,C^FH\^FDRemet.:^FS" + CRLF
        cLin += "^FT205,64^A0N,34,33^FB479,1,0,C^FH\^FD" + "Nome da Empresa" + "^FS" + CRLF
        cLin += "" + CRLF
        cLin += "^FT35,99^A0N,20,19^FH\^FD" + "Rua Teste 123" + "  Fone: " + "014 0000-1111" + "^FS" + CRLF
        cLin += "^FT35,123^A0N,20,19^FH\^FDCEP " + "17000-111" + " " + "Bauru" + "-" + "SP" + " CNPJ: " + "00.000.000/0000-00" + "^FS" + CRLF
        cLin += "" + CRLF
        cLin += "^FX Destinatario" + CRLF
        cLin += "^FO16,142^GB767,0,4^FS" + CRLF

        DbSelectArea("SA1")
        SA1->(DbSetOrder(1)) // Filial + Código + Loja
        If SA1->(MsSeek(FWxFilial("SA1") + SC5->C5_CLIENTE + SC5->C5_LOJACLI))
            cLin += "^FT35,176^A0N,23,24^FH\^FDC\A2digo:^FS" + CRLF
            cLin += "^FT142,177^A0N,25,24^FH\^FD" + SC5->C5_CLIENTE + "^FS" + CRLF
            cLin += "" + CRLF
            cLin += "^FT35,209^A0N,23,24^FH\^FDCliente:^FS" + CRLF
            cLin += "^FT142,209^A0N,25,24^FH\^FD" + SubStr(FWNoAccent(SA1->A1_NOME), 1, 40) + "^FS" + CRLF
            cLin += "" + CRLF
            cLin += "^FT35,242^A0N,23,24^FH\^FDEnd.:^FS" + CRLF
            cLin += "^FT142,243^A0N,25,24^FH\^FD" + Alltrim(SA1->A1_END) + "^FS" + CRLF
            cLin += "" + CRLF
            cLin += "^FT35,279^A0N,23,24^FH\^FDBairro:^FS" + CRLF
            cLin += "^FT142,279^A0N,25,24^FH\^FD" + Alltrim(SA1->A1_BAIRRO) + "    CEP: " + Alltrim(SA1->A1_CEP) + "^FS" + CRLF
            cLin += "" + CRLF
            cLin += "^FT35,312^A0N,23,24^FH\^FDCidade:^FS" + CRLF
            cLin += "^FT142,313^A0N,25,24^FH\^FD" + Alltrim(SA1->A1_MUN) + "   UF: " + Alltrim(SA1->A1_EST) + "^FS" + CRLF
            cLin += "" + CRLF
            cLin += "^FT35,345^A0N,23,24^FH\^FDTelefone:^FS" + CRLF
            cLin += "^FT142,345^A0N,25,24^FH\^FD(" + Alltrim(SA1->A1_DDD) + ") " + Alltrim(SA1->A1_TEL) + "^FS" + CRLF
            cLin += "" + CRLF
        EndIf
        cLin += "^FX Transportadora" + CRLF
        cLin += "^FO20,361^GB763,0,4^FS" + CRLF

        DbSelectArea("SA4")
        SA4->(DbSetOrder(1)) // Filial + Código
        if SA4->(MsSeek(FWxFilial("SA4") + SC5->C5_TRANSP))
            cLin += "^FT35,398^A0N,23,24^FH\^FDTransp.:^FS" + CRLF
            cLin += "^FT142,399^A0N,25,24^FH\^FD" + Alltrim(FWNoAccent(SA4->A4_NOME)) + "^FS" + CRLF
            cLin += "" + CRLF
            cLin += "^FT35,432^A0N,23,24^FH\^FDMunic.:^FS" + CRLF
            cLin += "^FT142,432^A0N,25,24^FH\^FD" + Alltrim(SA4->A4_MUN) + "^FS" + CRLF
            cLin += "" + CRLF
        EndIf

        cLin += "^FX Pedido e Volumes" + CRLF
        cLin += "^FO16,529^GB763,0,4^FS" + CRLF
        cLin += "^FT36,561^A0N,23,24^FH\^FDPedido n.:^FS" + CRLF
        cLin += "^FT172,561^A0N,23,24^FH\^FD" + Alltrim(SC5->C5_NUM) + " (Consta na DANFE)^FS" + CRLF
        cLin += "^FT326,607^A0N,34,33^FB237,1,0,C^FH\^FD" + Alltrim(Str(SC5->C5_VOLUME1))+ " " + Upper(Alltrim(SC5->C5_ESPECI1)) + "^FS" + CRLF
        cLin += "" + CRLF
        cLin += "^PQ1,0,1,Y^XZ" + CRLF

        If lLinux
            //Cria a pasta na temporária do linux
            cPasta := GetTempPath() + "etiq/"
            WaitRun("mkdir " + cPasta)

            //Gera o arquivo da etiqueta
            cArquivo  := "imprimir_rotulo"
            cArquivo  += ".txt"
            cConteudo := StrTran(cLin, CRLF, "\n")
            cComando  := ' -e "' + cConteudo + '" > ' + cPasta + cArquivo
            nRet      := ShellExecute("open", "/usr/bin/echo", cComando, "/", 1 )

            //Manda imprimir a etiqueta
            cImpressora := GetMV("MV_X_IMPLX") //Bar-Code-Printer-TT042-50
            cComando    := " -d " + cImpressora + " -o raw " + cPasta + cArquivo
            nRet        := ShellExecute("open", "/usr/bin/lp", cComando, "/", 1 )

        Else
            //Grava a etiqueta em uma pasta no Windows
            cArqTemp := "C:\TOTVS\zebraTmp.TXT"
            MemoWrite(cArqTemp, cLin)

            //Modo #1 de enviar para impressora direto para a porta (dependendo da versão do Windows não funciona)
            Copy File &(cArqTemp) To LPT1
		
            //Modo #2 gerando um arquivo .bat que faz a impressão
			//FErase("C:\TOTVS\impr_etiq.bat")
			//MemoWrite("C:\TOTVS\impr_etiq.bat", 'type "' + cArqTemp + '" > LTP1')
			//WaitRun("C:\TOTVS\impr_etiq.bat", 2)
        EndIf
    EndIf

Return
