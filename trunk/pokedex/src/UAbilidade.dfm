object Form_Abilidade: TForm_Abilidade
  Left = 353
  Top = 90
  Width = 198
  Height = 120
  BorderIcons = [biSystemMenu, biMinimize]
  Caption = 'Abilidade'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Icon.Data = {
    0000010001002020100000000000E80200001600000028000000200000004000
    0000010004000000000080020000000000000000000000000000000000000000
    0000000080000080000000808000800000008000800080800000C0C0C0008080
    80000000FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF000000
    0000000000000000000000000000000000000000000000000000000000000000
    0000000000000000000000000000000000000000000000000000000000000000
    0000000000000000000000000000000000000000033000000000000000000000
    0000000000300000000000000000000000000001BBBBB0000000000000000000
    0000B0BBBBBBB0000000000000000000000BB1BBBBBBBB110000000000000000
    003BBBBBBBBBBB73B0000000000000000001BBBBBBBBBBBB0000000000000000
    0000BBBBBBBBBB1BB10000000000000000003BBBBBBBBB171BB0000000000000
    0000BBBBBBBBBBB71B00000000000000001BB3BBBBBBBBBBBB10000000000000
    00BB1BBB1BBBBBBB0BBB00000000000000071BB19BB9113B1BBBBB0000000000
    0000BBBBB3B99B01BBBBBB00000000000000B0BBBB0BBB000BBBBB0000000000
    000030BBBBF0BB00003BB1000000000000000BBBBBBBB1000003B10000000000
    00000B3BBBBBBBB0000000000000000000003BB00000BBBB0000000000000000
    00000BB0000003B3300000000000000000003300000000003300000000000000
    0000300000000000000000000000000000000000000000000000000000000000
    0000000000000000000000000000000000000000000000000000000000000000
    000000000000000000000000000000000000000000000000000000000000FFFF
    FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9FFFFFFF8FFFFFFF8FFFFFF807FFFFE00
    3FFFFE0007FFFC0007FFFE000FFFFF0003FFFF0000FFFE0001FFFC0001FFFC00
    007FFE00003FFE00003FFF00383FFF003C3FFF803E3FFF800FFFFF1F07FFFF1F
    83FFFF1FE1FFFF3FF9FFFF3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
  OldCreateOrder = False
  OnActivate = FormActivate
  OnCanResize = FormCanResize
  PixelsPerInch = 96
  TextHeight = 13
  object Edit18: TEdit
    Left = 2
    Top = 3
    Width = 59
    Height = 21
    TabStop = False
    Color = clBlack
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -8
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    ReadOnly = True
    TabOrder = 4
    Text = 'Abilidade'
  end
  object ed_desc_abilid: TEdit
    Left = 2
    Top = 28
    Width = 185
    Height = 21
    Color = clBlack
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    MaxLength = 35
    ParentFont = False
    TabOrder = 1
  end
  object CBx_abilidade: TComboBox
    Left = 64
    Top = 3
    Width = 123
    Height = 21
    Color = clBlack
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ItemHeight = 13
    ParentFont = False
    TabOrder = 0
    OnChange = CBx_abilidadeChange
  end
  object Bot_novo: TButton
    Left = 16
    Top = 56
    Width = 75
    Height = 33
    Caption = 'Novo'
    TabOrder = 2
    OnClick = Bot_novoClick
  end
  object Bot_salv: TButton
    Left = 104
    Top = 56
    Width = 75
    Height = 33
    Caption = 'Gravar'
    TabOrder = 3
    OnClick = Bot_salvClick
  end
  object Ed_abil: TEdit
    Left = 64
    Top = 3
    Width = 122
    Height = 21
    CharCase = ecUpperCase
    Color = clBlack
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    MaxLength = 15
    ParentFont = False
    TabOrder = 5
    Visible = False
    OnExit = Ed_abilExit
  end
end
