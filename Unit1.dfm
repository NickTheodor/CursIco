object Form1: TForm1
  Left = 319
  Top = 270
  Width = 530
  Height = 215
  Caption = #1055#1086#1083#1091#1095#1077#1085#1080#1077' '#1080#1085#1092#1086#1088#1084#1072#1094#1080#1080' '#1086' '#1089#1080#1089#1090#1077#1084#1085#1099#1093' '#1082#1091#1088#1089#1086#1088#1072#1093' '#1080' '#1087#1080#1082#1090#1086#1075#1088#1072#1084#1084#1072#1093
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object RadioButton1: TRadioButton
    Left = 16
    Top = 8
    Width = 81
    Height = 17
    Caption = #1048#1082#1086#1085#1082#1080
    TabOrder = 0
    OnClick = RadioButton1Click
  end
  object RadioButton2: TRadioButton
    Left = 104
    Top = 8
    Width = 89
    Height = 17
    Caption = #1050#1091#1088#1089#1086#1088#1099
    TabOrder = 1
    OnClick = RadioButton2Click
  end
  object ComboBox1: TComboBox
    Left = 2
    Top = 40
    Width = 518
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 2
    OnChange = ComboBox1Change
  end
  object Panel1: TPanel
    Left = 0
    Top = 76
    Width = 522
    Height = 112
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 3
    object Image1: TImage
      Left = 49
      Top = 29
      Width = 72
      Height = 68
    end
    object Image2: TImage
      Left = 225
      Top = 29
      Width = 72
      Height = 68
    end
    object Image3: TImage
      Left = 401
      Top = 29
      Width = 72
      Height = 68
    end
    object Label1: TLabel
      Left = 48
      Top = 8
      Width = 70
      Height = 13
      Caption = #1048#1079#1086#1073#1088#1072#1078#1077#1085#1080#1077
    end
    object Label2: TLabel
      Left = 224
      Top = 8
      Width = 59
      Height = 13
      Caption = #1052#1072#1089#1082#1072' AND'
    end
    object Label3: TLabel
      Left = 400
      Top = 8
      Width = 52
      Height = 13
      Caption = #1052#1072#1089#1082#1072' OR'
    end
  end
  object Edit1: TEdit
    Left = 286
    Top = 8
    Width = 121
    Height = 18
    AutoSize = False
    BorderStyle = bsNone
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentColor = True
    ParentFont = False
    ReadOnly = True
    TabOrder = 4
  end
end
