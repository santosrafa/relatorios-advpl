//Bibliotecas
#Include "TOTVS.ch"
#Include "TopConn.ch"
#Include "RPTDef.ch"
#Include "FWPrintSetup.ch"

//Alinhamentos
#Define PAD_LEFT    0
#Define PAD_RIGHT   1
#Define PAD_CENTER  2
#Define PAD_JUSTIFY 3 //Opção disponível somente a partir da versão 1.6.2 da TOTVS Printer

/*/{Protheus.doc} zRel17c
Exemplo do FWMSPrinter com lAdjustToLegacy
@author Atilio
@since 11/12/2022
@version 1.0
@type function
/*/

User Function zRel17c()
    Local nLin     := 250
    Local nColuna  := 480
    Local oFont10  := TFont():New("Courier New",  10,  -10,  ,  .F.,  ,  ,  ,  .T.,  .F.)
    Local dDataGer := Date()
    Local cHoraGer := Time()
    Private oPrint
     
    ///Definindo o diretório como a temporária do S.O. e o nome do arquivo com a data e hora (sem dois pontos)
    cCaminho  := GetTempPath()
    cArquivo  := "zRel17c_" + dToS(dDataGer) + "_" + StrTran(cHoraGer, ':', '-')
    
    //Criando o objeto do FMSPrinter
    oPrint := FWMSPrinter():New(;
        cArquivo,; // cFilePrinter
        IMP_PDF,;  // nDevice
        .F.,;      // lAdjustToLegacy
        "",;       // cPathInServer
        .T.,;      // lDisabeSetup
        ,;         // lTReport
        ,;         // oPrintSetup
        "",;       // cPrinter
        ,;         // lServer
        ,;         // lParam10
        ,;         // lRaw
        .T.;       // lViewPDF
    )
    oPrint:cPathPDF := cCaminho
    oPrint:SetResolution(72)
    oPrint:SetPortrait()
    oPrint:SetPaperSize(DMPAPER_A4)
    oPrint:SetMargin(60, 60, 60, 60)
    oPrint:StartPage()

    //Imprime a foto
    fImpFoto(nLin,  75,  "\x_relatorios\img_func.png",  370,  470)

    //Nome da Empresa
    fFazLinha(nLin,      nColuna - 10  ,   nLin + 60,  nColuna - 10)   // | Coluna 1
    fFazLinha(nLin,      nColuna + 1315,   nLin + 60,  nColuna + 1315) // | Coluna 2
    fFazLinha(nLin + 60, nColuna - 10  ,   nLin + 60,  nColuna + 1315) // _ Linha entre as colunas
    fImprime(nLin, nColuna,  "Atilio Sistemas", oFont10)               // Texto

    //Site
    fFazLinha(nLin,      nColuna + 1325, nLin + 60,  nColuna + 1325)   // | Coluna 1
    fFazLinha(nLin,      nColuna + 1820, nLin + 60,  nColuna + 1820)   // | Coluna 2
    fFazLinha(nLin + 60, nColuna + 1325, nLin + 60,  nColuna + 1820)   // _ Linha entre as colunas
    fImprime(nLin, nColuna + 1335, "atiliosistemas.com", oFont10)      // Texto
    nLin  += 90

    //e-Mail
    fFazLinha(nLin,      nColuna - 10  , nLin + 60,  nColuna - 10)     // | Coluna 1
    fFazLinha(nLin,      nColuna + 1820, nLin + 60,  nColuna + 1820)   // | Coluna 2
    fFazLinha(nLin + 60, nColuna - 10  , nLin + 60,  nColuna + 1820)   // _ Linha entre as colunas
    fImprime(nLin, nColuna, "contato@atiliosistemas.com", oFont10)     // Texto
    nLin  += 90

    //Cidade
    fFazLinha(nLin,      nColuna - 10  , nLin + 60 ,  nColuna - 10)    // | Coluna 1
    fFazLinha(nLin,      nColuna + 1315, nLin + 60 ,  nColuna + 1315)  // | Coluna 2
    fFazLinha(nLin + 60, nColuna - 10  , nLin + 60 ,  nColuna + 1315)  // _ Linha entre as colunas
    fImprime(nLin, nColuna, "Bauru", oFont10)                          // Texto

    //Estado
    fFazLinha(nLin,      nColuna + 1325, nLin + 60,  nColuna + 1325)   // | Coluna 1
    fFazLinha(nLin,      nColuna + 1820, nLin + 60,  nColuna + 1820)   // | Coluna 2
    fFazLinha(nLin + 60, nColuna + 1325, nLin + 60,  nColuna + 1820)   // _ Linha entre as colunas
    fImprime(nLin, nColuna + 1335, "SP", oFont10)                      // Texto
    nLin  += 90

    //WhatsApp
    fFazLinha(nLin,      nColuna - 10 , nLin + 60,  nColuna - 10)      // | Coluna 1
    fFazLinha(nLin,      nColuna + 730, nLin + 60,  nColuna + 730)     // | Coluna 2
    fFazLinha(nLin + 60, nColuna - 10 , nLin + 60,  nColuna + 730)     // _ Linha entre as colunas
    fImprime(nLin, nColuna, "(14) 9 9738-5495", oFont10)               // Texto

    //Nome do Funcionário
    fFazLinha(nLin,      nColuna + 740 , nLin + 60,  nColuna + 740)    // | Coluna 1
    fFazLinha(nLin,      nColuna + 1315, nLin + 60,  nColuna + 1315)   // | Coluna 2
    fFazLinha(nLin + 60, nColuna + 740 , nLin + 60,  nColuna + 1315)   // _ Linha entre as colunas
    fImprime(nLin, nColuna + 750, "Daniel Atilio", oFont10)            // Texto

    //Data de Nascimento
    fFazLinha(nLin,      nColuna + 1325, nLin + 60,  nColuna + 1325)   // | Coluna 1
    fFazLinha(nLin,      nColuna + 1820, nLin + 60,  nColuna + 1820)   // | Coluna 2
    fFazLinha(nLin + 60, nColuna + 1325, nLin + 60,  nColuna + 1820)   // _ Linha entre as colunas
    fImprime(nLin, nColuna + 1335, "12/07/1993", oFont10)              // Texto

    //Finaliza a página e exibe
    oPrint:EndPage() 
    oPrint:Preview()
Return

Static Function fImpFoto(nLinha, nColuna, cBitmap, nLargura, nAltura)
	nLinha    := nLinha   / 4
	nColuna   := nColuna  / 4
	nLargura  := nLargura / 4
	nAltura   := nAltura  / 4

	oPrint:SayBitmap(nLinha, nColuna, cBitMap, nLargura, nAltura)
Return

Static Function fImprime(nLinha, nColuna, cTexto, oFonte, nCompat1, nCompat2, nCompat3, nAlinham, nLargura)
	Default nLargura := 800
	Default nAlinham := PAD_LEFT

	nLinha   := nLinha  / 4
	nColuna  := nColuna / 4

	oPrint:SayAlign(nLinha, nColuna,  cTexto, oFonte, nLargura, 10, , nAlinham,  )
Return

Static Function fFazLinha(nLinIni, nColIni, nLinFin, nColFin)
	nLinIni := nLinIni / 4
	nColIni := nColIni / 4
	nLinFin := nLinFin / 4
	nColFin := nColFin / 4	

	oPrint:Line(nLinIni, nColIni, nLinFin, nColFin)
Return
