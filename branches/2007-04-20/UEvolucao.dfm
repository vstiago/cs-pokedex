object FormEvolucao: TFormEvolucao
  Left = 193
  Top = 91
  Width = 358
  Height = 103
  BorderIcons = [biSystemMenu, biMinimize]
  Caption = 'Evolução'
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
  object CBx_De: TComboBox
    Left = 55
    Top = 28
    Width = 105
    Height = 21
    Color = clBlack
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ItemHeight = 13
    ParentFont = False
    TabOrder = 1
  end
  object CBx_Para: TComboBox
    Left = 163
    Top = 28
    Width = 105
    Height = 21
    Color = clBlack
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ItemHeight = 13
    ParentFont = False
    TabOrder = 2
  end
  object CBx_ind: TComboBox
    Left = 3
    Top = 28
    Width = 49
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
    OnChange = CBx_indChange
  end
  object Ed_como: TEdit
    Left = 55
    Top = 52
    Width = 129
    Height = 21
    Color = clBlack
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    MaxLength = 20
    ParentFont = False
    TabOrder = 3
  end
  object Edit2: TEdit
    Left = 3
    Top = 4
    Width = 49
    Height = 21
    TabStop = False
    Color = clBlack
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    ReadOnly = True
    TabOrder = 6
    Text = 'Índice'
  end
  object Edit3: TEdit
    Left = 55
    Top = 4
    Width = 105
    Height = 21
    TabStop = False
    Color = clBlack
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    ReadOnly = True
    TabOrder = 7
    Text = 'De:'
  end
  object Edit4: TEdit
    Left = 163
    Top = 4
    Width = 104
    Height = 21
    TabStop = False
    Color = clBlack
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    ReadOnly = True
    TabOrder = 8
    Text = 'Para:'
  end
  object Edit5: TEdit
    Left = 3
    Top = 52
    Width = 50
    Height = 21
    TabStop = False
    Color = clBlack
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    ReadOnly = True
    TabOrder = 9
    Text = 'Como:'
  end
  object Bot_Novo: TButton
    Left = 272
    Top = 8
    Width = 75
    Height = 25
    Caption = 'Novo'
    TabOrder = 4
    OnClick = Bot_NovoClick
  end
  object Bot_Gravar: TButton
    Left = 272
    Top = 40
    Width = 75
    Height = 25
    Caption = 'Gravar'
    Default = True
    TabOrder = 5
    OnClick = Bot_GravarClick
  end
end
