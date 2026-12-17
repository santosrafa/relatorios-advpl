//Bibliotecas
#Include "TOTVS.ch"

/*/{Protheus.doc} zRel17
Exemplo de geração de relatório com FWMSPrinter (do antigo TMSPrinter)
@author Atilio
@since 11/12/2022
@version 1.0
@type function
/*/
 
User Function zRel17()
    Local aArea := FWGetArea()
    Local nOpc  := 0

    //Mostra a pergunta para ver qual relatório o usuário quer gerar
    nOpc := Aviso("Qual opção?", "Clique abaixo em uma opção de relatório que você deseja", {"1=TMSPrinter", "2=FWMSPrinter com lAdjustToLegacy", "3=FWMSPrinter com matemática"}, 2, "Selecione um tipo de relatório")
    If nOpc == 1
        u_zRel17a()
    ElseIf nOpc == 2
        u_zRel17b()
    ElseIf nOpc == 3
        u_zRel17c()
    Else
        FWAlertError("Opção não reconhecida!", "Atenção")
    EndIf

    FWRestArea(aArea)
Return
