inherited FViewEmpresa: TFViewEmpresa
  Caption = 'FViewEmpresa'
  StyleElements = [seFont, seClient, seBorder]
  TextHeight = 15
  inherited pnBotoes: TPanel
    StyleElements = [seFont, seClient, seBorder]
  end
  object edtID: TLabeledEdit
    Left = 24
    Top = 32
    Width = 73
    Height = 23
    EditLabel.Width = 11
    EditLabel.Height = 15
    EditLabel.Caption = 'ID'
    NumbersOnly = True
    TabOrder = 1
    Text = ''
  end
  object edtNome: TLabeledEdit
    Left = 24
    Top = 80
    Width = 369
    Height = 23
    EditLabel.Width = 33
    EditLabel.Height = 15
    EditLabel.Caption = 'Nome'
    TabOrder = 2
    Text = ''
  end
  object chkAtiva: TCheckBox
    Left = 24
    Top = 120
    Width = 97
    Height = 17
    Caption = 'Ativa'
    Checked = True
    State = cbChecked
    TabOrder = 3
  end
end
