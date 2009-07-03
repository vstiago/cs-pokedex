object Form1: TForm1
  Left = 286
  Top = 378
  Width = 696
  Height = 303
  Caption = 'Form1'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Button1: TButton
    Left = 24
    Top = 136
    Width = 75
    Height = 25
    Caption = 'Button1'
    TabOrder = 0
    OnClick = Button1Click
  end
  object ProgressBar1: TProgressBar
    Left = 24
    Top = 168
    Width = 657
    Height = 16
    Min = 0
    Max = 151
    TabOrder = 1
  end
  object ProgressBar2: TProgressBar
    Left = 24
    Top = 232
    Width = 657
    Height = 16
    Min = 0
    Max = 386
    TabOrder = 2
  end
  object Button2: TButton
    Left = 24
    Top = 200
    Width = 75
    Height = 25
    Caption = 'Button2'
    TabOrder = 3
    OnClick = Button2Click
  end
  object Memo1: TMemo
    Left = 8
    Top = 8
    Width = 673
    Height = 113
    Lines.Strings = (
      'Memo1')
    TabOrder = 4
  end
end
