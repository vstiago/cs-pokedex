object FormLoca: TFormLoca
  Left = 342
  Top = 61
  Width = 428
  Height = 98
  Caption = 'Localizar Pokemon'
  Color = clRed
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnActivate = FormActivate
  PixelsPerInch = 96
  TextHeight = 13
  object Ed_loca: TEdit
    Left = 8
    Top = 16
    Width = 305
    Height = 21
    CharCase = ecUpperCase
    Color = clBlack
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object Bot_Loca: TButton
    Left = 320
    Top = 8
    Width = 97
    Height = 25
    Caption = 'Localizar Próxima'
    Default = True
    TabOrder = 1
    OnClick = Bot_LocaClick
  end
  object Button2: TButton
    Left = 320
    Top = 40
    Width = 97
    Height = 25
    Cancel = True
    Caption = 'Cancelar'
    TabOrder = 2
    OnClick = Button2Click
  end
end
