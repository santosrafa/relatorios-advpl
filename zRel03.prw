//Bibliotecas
#Include "Totvs.ch"

/*/{Protheus.doc} User Function zRel03
Relatório de Produtos (com BeginSQL)
@author Atilio
@since 27/11/2022
@version 1.0
@type function
/*/

User Function zRel03()
	Local aArea := FWGetArea()
	Local oReport
	Local aPergs   := {}
	Local cProdDe  := Space(TamSX3('B1_COD')[1])
	Local cProdAte := StrTran(cProdDe, ' ', 'Z')
	Local cTipoDe  := Space(TamSX3('B1_TIPO')[1])
	Local cTipoAte := StrTran(cTipoDe, ' ', 'Z')
	Local nOrden   := 1
	
	//Adicionando os parametros do ParamBox
	aAdd(aPergs, {1, "Produto De",  cProdDe,  "", ".T.", "SB1", ".T.", 80,  .F.}) // MV_PAR01
	aAdd(aPergs, {1, "Produto Até", cProdAte, "", ".T.", "SB1", ".T.", 80,  .T.}) // MV_PAR02
	aAdd(aPergs, {1, "Tipo De",     cTipoDe,  "", ".T.", "02",  ".T.", 40,  .F.}) // MV_PAR03
	aAdd(aPergs, {1, "Tipo Até",    cTipoAte, "", ".T.", "02",  ".T.", 40,  .T.}) // MV_PAR04
    aAdd(aPergs, {2, "Ordenar por", nOrden, {"1=Código do Produto", "2=Descrição do Produto", "3=Unidade de Medida"},  100, ".T.", .T.}) // MV_PAR05
	
	//Se a pergunta for confirma, cria as definicoes do relatorio
	If ParamBox(aPergs, "Informe os parâmetros", , , , , , , , , .F., .F.)
        MV_PAR05 := Val(cValToChar(MV_PAR05))

		oReport := fReportDef()
		oReport:PrintDialog()
	EndIf
	
	FWRestArea(aArea)
Return

/*/{Protheus.doc} fReportDef
Definicoes do relatorio zRel03
@author Atilio
@since 27/11/2022
@version 1.0
@type function
/*/

Static Function fReportDef()
	Local oReport
	Local oSection := Nil
	
	//Criacao do componente de impressao
	oReport := TReport():New( "zRel03",;
		"Relatório de Produto",;
		,;
		{|oReport| fRepPrint(oReport),};
		)
	oReport:SetTotalInLine(.F.)
	oReport:lParamPage := .F.
	oReport:oPage:SetPaperSize(9)
	
	//Orientacao do Relatorio
	oReport:SetPortrait()
	
	//Definicoes da fonte utilizada
	oReport:SetLineHeight(50)
	oReport:nFontBody := 12
	
	//Criando a secao de dados
	oSection := TRSection():New( oReport,;
		"Dados",;
		{"QRY_REP"})
	oSection:SetTotalInLine(.F.)
	
	//Colunas do relatorio
	TRCell():New(oSection, "B1_COD",    "QRY_REP", "Codigo",     /*cPicture*/, 15, /*lPixel*/, /*{|| code-block de impressao }*/, "LEFT", /*lLineBreak*/, "LEFT", /*lCellBreak*/, /*nColSpace*/, /*lAutoSize*/, /*nClrBack*/, /*nClrFore*/, .T.)
	TRCell():New(oSection, "B1_DESC",   "QRY_REP", "Descricao",  /*cPicture*/, 30, /*lPixel*/, /*{|| code-block de impressao }*/, "LEFT", /*lLineBreak*/, "LEFT", /*lCellBreak*/, /*nColSpace*/, /*lAutoSize*/, /*nClrBack*/, /*nClrFore*/, .F.)
	TRCell():New(oSection, "B1_TIPO",   "QRY_REP", "Tipo",       /*cPicture*/, 02, /*lPixel*/, /*{|| code-block de impressao }*/, "LEFT", /*lLineBreak*/, "LEFT", /*lCellBreak*/, /*nColSpace*/, /*lAutoSize*/, /*nClrBack*/, /*nClrFore*/, .F.)
	TRCell():New(oSection, "X5_DESCRI", "QRY_REP", "Tp. Descr.", /*cPicture*/, 55, /*lPixel*/, /*{|| code-block de impressao }*/, "LEFT", /*lLineBreak*/, "LEFT", /*lCellBreak*/, /*nColSpace*/, /*lAutoSize*/, /*nClrBack*/, /*nClrFore*/, .F.)
	TRCell():New(oSection, "B1_UM",     "QRY_REP", "Unid. Med.", /*cPicture*/, 02, /*lPixel*/, /*{|| code-block de impressao }*/, "LEFT", /*lLineBreak*/, "LEFT", /*lCellBreak*/, /*nColSpace*/, /*lAutoSize*/, /*nClrBack*/, /*nClrFore*/, .F.)
	TRCell():New(oSection, "AH_DESCPO", "QRY_REP", "UM. Descr.", /*cPicture*/, 40, /*lPixel*/, /*{|| code-block de impressao }*/, "LEFT", /*lLineBreak*/, "LEFT", /*lCellBreak*/, /*nColSpace*/, /*lAutoSize*/, /*nClrBack*/, /*nClrFore*/, .F.)
	
	//Totalizadores
	TRFunction():New(oSection:Cell("B1_COD"), , "COUNT", , , "@E 999,999,999", , .F.)
	
Return oReport

/*/{Protheus.doc} fRepPrint
Impressao do relatorio zRel03
@author Atilio
@since 27/11/2022
@version 1.0
@type function
/*/

Static Function fRepPrint(oReport)
	Local aArea    := FWGetArea()
	Local oSectDad := Nil
    Local cOrdenac := ""

    //Monta os campos de ordenação
    If MV_PAR05 == 1
	    cOrdenac := "%B1_COD%"
    ElseIf MV_PAR05 == 2
        cOrdenac := "%B1_DESC%"
    ElseIf MV_PAR05 == 3
        cOrdenac := "%B1_UM%"
    EndIf
	
	//Pegando as secoes do relatorio
	oSectDad := oReport:Section(1)

    //Inicializa a query
    oSectDad:BeginQuery()
    BeginSql Alias "QRY_REP"
	
	//Montando consulta de dados
	SELECT 
	    B1_COD, 
	    B1_DESC, 
	    B1_TIPO, 
	    X5_DESCRI, 
	    B1_UM, 
	    AH_DESCPO 
	FROM 
	    %table:SB1% SB1 
	    LEFT JOIN %table:SX5% SX5 ON ( 
	       X5_FILIAL = %xFilial:SX5%
	       AND X5_TABELA = '02' 
	       AND X5_CHAVE = B1_TIPO 
	       AND SX5.%notDel%
	    ) 
	    LEFT JOIN %table:SAH% SAH ON ( 
	       AH_FILIAL = %xFilial:SAH%
	       AND AH_UNIMED = B1_UM 
	       AND SAH.%notDel%
	    ) 
	WHERE 
	    B1_FILIAL = %xFilial:SB1%
	    AND B1_COD >= %exp:MV_PAR01%
	    AND B1_COD <= %exp:MV_PAR02%
	    AND B1_TIPO >= %exp:MV_PAR03%
	    AND B1_TIPO <= %exp:MV_PAR04%
	    AND B1_MSBLQL != '1' 
	    AND SB1.%notDel%
	ORDER BY 
        %exp:cOrdenac%

    //Finaliza a query e imprime a seção
    EndSql
    oSectDad:EndQuery()
    oSectDad:Print()
	
	FWRestArea(aArea)
Return
