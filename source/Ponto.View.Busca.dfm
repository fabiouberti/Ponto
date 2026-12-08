inherited FViewSearch: TFViewSearch
  Caption = 'FViewSearch'
  KeyPreview = True
  StyleElements = [seFont, seClient, seBorder]
  OnKeyUp = FormKeyUp
  OnShow = FormShow
  TextHeight = 17
  object Panel1: TPanel
    Left = 0
    Top = 392
    Width = 624
    Height = 49
    Align = alBottom
    BevelOuter = bvNone
    ShowCaption = False
    TabOrder = 0
    object BtnSelect: TSpeedButton
      Left = 0
      Top = 0
      Width = 99
      Height = 49
      Align = alLeft
      Caption = 'Selecionar'
      OnClick = BtnSelectClick
      ExplicitLeft = 1
      ExplicitTop = 1
      ExplicitHeight = 47
    end
    object BtnCancel: TSpeedButton
      Left = 99
      Top = 0
      Width = 99
      Height = 49
      Align = alLeft
      Caption = 'Cancelar'
      OnClick = BtnCancelClick
      ExplicitLeft = 106
      ExplicitTop = 6
      ExplicitHeight = 47
    end
  end
  object PnlFilter: TPanel
    Left = 0
    Top = 0
    Width = 624
    Height = 65
    Align = alTop
    BevelOuter = bvNone
    Caption = 'PnlFilter'
    ShowCaption = False
    TabOrder = 1
    DesignSize = (
      624
      65)
    object BtnSearch: TSpeedButton
      Left = 447
      Top = 37
      Width = 82
      Height = 22
      Anchors = [akLeft, akBottom]
      Caption = 'Pesquisar'
      OnClick = BtnSearchClick
      ExplicitTop = 93
    end
    object EdtSearch: TLabeledEdit
      Left = 135
      Top = 34
      Width = 306
      Height = 25
      Anchors = [akLeft, akBottom]
      EditLabel.Width = 31
      EditLabel.Height = 17
      EditLabel.Caption = 'Texto'
      TabOrder = 0
      Text = ''
    end
    object CboSearch: TComboBox
      Left = 16
      Top = 34
      Width = 113
      Height = 25
      Style = csDropDownList
      Anchors = [akLeft, akBottom]
      TabOrder = 1
    end
  end
  object lvDataList: TListView
    Left = 0
    Top = 65
    Width = 624
    Height = 327
    Align = alClient
    BorderStyle = bsNone
    Columns = <>
    TabOrder = 2
    ViewStyle = vsReport
  end
end
