inherited FViewFuncionario: TFViewFuncionario
  Caption = 'FViewFuncionario'
  ClientHeight = 248
  ClientWidth = 373
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 389
  ExplicitHeight = 287
  TextHeight = 15
  inherited pnBotoes: TPanel
    Top = 207
    Width = 373
    StyleElements = [seFont, seClient, seBorder]
    ExplicitTop = 207
    ExplicitWidth = 373
  end
  object EdtNomePessoa: TLabeledEdit
    Left = 72
    Top = 32
    Width = 292
    Height = 23
    EditLabel.Width = 90
    EditLabel.Height = 15
    EditLabel.Caption = 'Nome completo '
    TabOrder = 2
    Text = ''
  end
  object EdtIdPessoa: TLabeledEdit
    Left = 10
    Top = 32
    Width = 56
    Height = 23
    EditLabel.Width = 39
    EditLabel.Height = 15
    EditLabel.Caption = 'C'#243'digo'
    TabOrder = 1
    Text = '1'
    OnKeyUp = EdtIdPessoaKeyUp
  end
  object EdtDescEmpresa: TLabeledEdit
    Left = 72
    Top = 80
    Width = 292
    Height = 23
    EditLabel.Width = 64
    EditLabel.Height = 15
    EditLabel.Caption = 'Raz'#227'o social'
    TabOrder = 4
    Text = ''
  end
  object EdtIdEmpresa: TLabeledEdit
    Left = 10
    Top = 80
    Width = 56
    Height = 23
    EditLabel.Width = 39
    EditLabel.Height = 15
    EditLabel.Caption = 'C'#243'digo'
    TabOrder = 3
    Text = ''
  end
  object EdtDtInicio: TLabeledEdit
    Left = 192
    Top = 136
    Width = 83
    Height = 23
    EditLabel.Width = 29
    EditLabel.Height = 15
    EditLabel.Caption = 'In'#237'cio'
    TabOrder = 6
    Text = ''
  end
  object EdtPasswordRegister: TLabeledEdit
    Left = 8
    Top = 136
    Width = 173
    Height = 23
    EditLabel.Width = 117
    EditLabel.Height = 15
    EditLabel.Caption = 'C'#243'digo registro ponto'
    PasswordChar = '@'
    TabOrder = 5
    Text = ''
  end
  object EdtDtFim: TLabeledEdit
    Left = 281
    Top = 136
    Width = 83
    Height = 23
    EditLabel.Width = 20
    EditLabel.Height = 15
    EditLabel.Caption = 'Fim'
    TabOrder = 7
    Text = ''
  end
  object ChkAtivo: TCheckBox
    Left = 8
    Top = 176
    Width = 97
    Height = 17
    Caption = 'Ativo'
    Checked = True
    State = cbChecked
    TabOrder = 8
  end
end
