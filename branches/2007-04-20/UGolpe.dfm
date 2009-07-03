object FormGolpe: TFormGolpe
  Left = 331
  Top = 312
  BorderIcons = [biSystemMenu, biMinimize]
  Caption = 'Golpe'
  ClientHeight = 312
  ClientWidth = 507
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
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 507
    Height = 25
    Caption = 'ToolBar1'
    Color = clMenu
    Images = Principal.ImageList1
    ParentColor = False
    TabOrder = 0
    ExplicitWidth = 509
    object Bot_salv: TToolButton
      Left = 0
      Top = 0
      Hint = 'Salvar Golpe'
      Caption = 'Bot_salv'
      ImageIndex = 1
      ParentShowHint = False
      ShowHint = True
      OnClick = Bot_salvClick
    end
    object ToolButton4: TToolButton
      Left = 23
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 3
      Style = tbsSeparator
    end
    object Bot_loca: TToolButton
      Left = 31
      Top = 0
      Hint = 'Localizar Golpe'
      Caption = 'Bot_loca'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      OnClick = Bot_locaClick
    end
    object ToolButton6: TToolButton
      Left = 54
      Top = 0
      Width = 8
      Caption = 'ToolButton6'
      ImageIndex = 4
      Style = tbsSeparator
    end
  end
  object Memo_desc: TMemo
    Left = 97
    Top = 241
    Width = 181
    Height = 69
    Color = clBlack
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    OnChange = Memo_descChange
  end
  object Edit7: TEdit
    Left = 173
    Top = 214
    Width = 105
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
    TabOrder = 2
    Text = 'Descri'#231#227'o'
  end
  object CBx_Tipo3: TComboBox
    Left = 49
    Top = 217
    Width = 118
    Height = 21
    Color = clBlack
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ItemHeight = 13
    ParentFont = False
    TabOrder = 3
    OnChange = CBx_Tipo3Change
  end
  object Edt_forca: TEdit
    Left = 49
    Top = 241
    Width = 45
    Height = 21
    Color = clBlack
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -8
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    OnChange = Edt_forcaChange
  end
  object Edt_acerto: TEdit
    Left = 49
    Top = 265
    Width = 45
    Height = 21
    Color = clBlack
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -8
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 5
    OnChange = Edt_acertoChange
  end
  object Edt_pp: TEdit
    Left = 49
    Top = 289
    Width = 45
    Height = 21
    Color = clBlack
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -8
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 6
    OnChange = Edt_ppChange
  end
  object Edit9: TEdit
    Left = 1
    Top = 289
    Width = 45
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
    TabOrder = 7
    Text = 'PP'
  end
  object Edit5: TEdit
    Left = 1
    Top = 265
    Width = 45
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
    TabOrder = 8
    Text = 'Acerto'
  end
  object Edit4: TEdit
    Left = 1
    Top = 241
    Width = 45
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
    TabOrder = 9
    Text = 'For'#231'a'
  end
  object Edit1: TEdit
    Left = 1
    Top = 217
    Width = 45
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
    TabOrder = 10
    Text = 'Tipo'
  end
  object ListGolpe2: TListBox
    Left = 48
    Top = 25
    Width = 229
    Height = 192
    Color = clBlack
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ItemHeight = 13
    ParentFont = False
    TabOrder = 11
    OnKeyUp = ListGolpe2KeyUp
    OnMouseUp = ListGolpe2MouseUp
  end
  object Ind_Golpe: TListBox
    Left = 0
    Top = 25
    Width = 45
    Height = 192
    Color = clBlack
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ItemHeight = 13
    ParentFont = False
    TabOrder = 12
    OnKeyUp = Ind_GolpeKeyUp
    OnMouseUp = Ind_GolpeMouseUp
  end
  object ListaPokes: TListBox
    Left = 279
    Top = 25
    Width = 225
    Height = 284
    Color = clBlack
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ItemHeight = 13
    ParentFont = False
    TabOrder = 13
  end
  object FindDialog1: TFindDialog
    Options = [frDown, frFindNext, frHideMatchCase, frHideWholeWord, frHideUpDown, frMatchCase, frDisableMatchCase, frDisableUpDown, frDisableWholeWord, frReplaceAll, frWholeWord]
    OnFind = FindDialog1Find
    Left = 260
    Top = 5
  end
end
