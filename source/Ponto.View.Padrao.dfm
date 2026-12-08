object FViewPadrao: TFViewPadrao
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'FViewPadrao'
  ClientHeight = 298
  ClientWidth = 464
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnBotoes: TPanel
    Left = 0
    Top = 257
    Width = 464
    Height = 41
    Align = alBottom
    BevelOuter = bvNone
    Caption = 'pnBotoes'
    ShowCaption = False
    TabOrder = 0
    ExplicitTop = 153
    ExplicitWidth = 624
    object btnCancelar: TSpeedButton
      Left = 90
      Top = 0
      Width = 90
      Height = 41
      Align = alLeft
      Caption = 'Cancelar'
      OnClick = btnCancelarClick
      ExplicitLeft = 91
      ExplicitTop = 1
      ExplicitHeight = 39
    end
    object btnSalvar: TSpeedButton
      Left = 0
      Top = 0
      Width = 90
      Height = 41
      Align = alLeft
      Caption = 'Salvar'
      OnClick = btnSalvarClick
      ExplicitLeft = 1
      ExplicitTop = 1
      ExplicitHeight = 39
    end
  end
end
