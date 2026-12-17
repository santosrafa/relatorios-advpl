//Bibliotecas
#Include "Totvs.ch"
#Include "RESTFul.ch"
#Include "TopConn.ch"

/*/{Protheus.doc} WSRESTFUL zWsRel
WebService de Relatório
@author Atilio
@since 17/12/2022
@version 1.0
@obs Codigo gerado automaticamente pelo Autumn Code Maker
@see http://autumncodemaker.com
/*/

WSRESTFUL zWsRel DESCRIPTION 'WebService de Relatório'
    //Atributos
    WSDATA produtoDe         AS STRING
    WSDATA produtoAte        AS STRING
    WSDATA tipoDe            AS STRING
    WSDATA tipoAte           AS STRING
    WSDATA ordenacao         AS STRING
 
    //Métodos
    WSMETHOD GET  REL  DESCRIPTION 'Retorna o relatório em Base64' WSSYNTAX '/zWsRel/get_rel?produtoDe={codigo}&produtoAte={codigo}&tipoDe={tipo}&tipoAte={tipo}&ordenacao={ordem}'                       PATH 'get_rel'        PRODUCES APPLICATION_JSON
END WSRESTFUL

/*/{Protheus.doc} WSMETHOD GET REL
Faz a montagem do relatório e retorna em base64
@author Atilio
@since 17/12/2022
@version 1.0
@param id, Caractere, String que será pesquisada através do MsSeek
@obs Codigo gerado automaticamente pelo Autumn Code Maker
@see http://autumncodemaker.com
/*/

WSMETHOD GET REL WSRECEIVE produtoDe, produtoAte, tipoDe, tipoAte, ordenacao WSSERVICE zWsRel
    Local lRet       := .T.
    Local jResponse  := JsonObject():New()
    Local cProdDe  := Space(TamSX3('B1_COD')[1])
	Local cProdAte := StrTran(cProdDe, ' ', 'Z')
	Local cTipoDe  := Space(TamSX3('B1_TIPO')[1])
	Local cTipoAte := StrTran(cTipoDe, ' ', 'Z')
	Local cOrdem   := "1"
    Local cArquivo := ""
    Local cBase64  := ""

    //Define os parâmetros para o relatório
    MV_PAR01 := Iif(Empty(::produtoDe),  cProdDe,  ::produtoDe)
    MV_PAR02 := Iif(Empty(::produtoAte), cProdAte, ::produtoAte)
    MV_PAR03 := Iif(Empty(::tipoDe),     cTipoDe,  ::tipoDe)
    MV_PAR04 := Iif(Empty(::tipoAte),    cTipoAte, ::tipoAte)
    MV_PAR05 := Val(Iif(Empty(::ordenacao),  cOrdem,   ::ordenacao))

    //Aciona a impressão do relatório
    cArquivo := u_zRel25()

    //Se tiver o relatório
    If ! Empty(cArquivo) .And. File(cArquivo)
        cBase64 := fFile64(cArquivo)

        jResponse['arquivo']  := cArquivo
        jResponse['conteudo'] := cBase64
    Else
        jResponse['errorId']  := 'REL001'
        jResponse['error']    := 'Relatorio não foi gerado'
        jResponse['solution'] := 'Verifique os parametros enviados'
    EndIf
    

    //Define o retorno
    Self:SetContentType('application/json')
    Self:SetResponse(jResponse:toJSON())
Return lRet

Static Function fFile64(cArquivo)
	Local cConteudo := ""
	Local cString64 := ""
	Local oFile

	//Se o arquivo existir
	If File(cArquivo)

		//Tenta abrir o arquivo e pegar o conteudo
		oFile := FwFileReader():New(cArquivo)
		If oFile:Open()

			//Se deu certo abrir o arquivo, pega o conteudo e transforma em base 64
			cConteudo  := oFile:FullRead()
			cString64  := Encode64(cConteudo, , .F., .F.)
		EndIf
		oFile:Close()
	EndIf
Return cString64
