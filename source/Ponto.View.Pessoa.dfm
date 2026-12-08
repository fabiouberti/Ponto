inherited FViewPessoa: TFViewPessoa
  Caption = 'FViewPessoa'
  ClientHeight = 350
  ClientWidth = 494
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 510
  ExplicitHeight = 389
  TextHeight = 15
  object ImgFoto: TImage [0]
    Left = 24
    Top = 80
    Width = 105
    Height = 105
  end
  object BtnSelectPhoto: TSpeedButton [1]
    Left = 152
    Top = 136
    Width = 329
    Height = 59
    Caption = 'Selecionar foto'
    OnClick = BtnSelectPhotoClick
  end
  inherited pnBotoes: TPanel
    Top = 309
    Width = 494
    StyleElements = [seFont, seClient, seBorder]
  end
  object EdtId: TLabeledEdit
    Left = 24
    Top = 40
    Width = 73
    Height = 23
    EditLabel.Width = 39
    EditLabel.Height = 15
    EditLabel.Caption = 'C'#243'digo'
    TabOrder = 1
    Text = ''
    OnKeyUp = EdtIdKeyUp
  end
  object EdtFullName: TLabeledEdit
    Left = 103
    Top = 40
    Width = 298
    Height = 23
    EditLabel.Width = 89
    EditLabel.Height = 15
    EditLabel.Caption = 'Nome Completo'
    TabOrder = 2
    Text = ''
  end
  object EdtCaminhoFoto: TLabeledEdit
    Left = 152
    Top = 94
    Width = 329
    Height = 23
    TabStop = False
    EditLabel.Width = 74
    EditLabel.Height = 15
    EditLabel.Caption = 'Caminho foto'
    TabOrder = 4
    Text = ''
  end
  object EdtEMail: TLabeledEdit
    Left = 24
    Top = 224
    Width = 457
    Height = 23
    EditLabel.Width = 34
    EditLabel.Height = 15
    EditLabel.Caption = 'E-Mail'
    TabOrder = 5
    Text = ''
  end
  object EdtRegisterAt: TLabeledEdit
    Left = 24
    Top = 266
    Width = 121
    Height = 23
    EditLabel.Width = 76
    EditLabel.Height = 15
    EditLabel.Caption = 'Registrado em'
    TabOrder = 6
    Text = ''
  end
  object ChkActive: TCheckBox
    Left = 407
    Top = 43
    Width = 74
    Height = 17
    Caption = 'Ativo'
    TabOrder = 3
  end
  object FodPhoto: TFileOpenDialog
    FavoriteLinks = <>
    FileName = 'E:\Dev\projetos\Ponto\source'
    FileTypes = <>
    Options = []
    Left = 144
    Top = 152
  end
end
