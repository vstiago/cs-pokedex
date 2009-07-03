object AddGolpe: TAddGolpe
  Left = 192
  Top = 107
  Width = 299
  Height = 272
  BorderIcons = [biSystemMenu, biMinimize]
  Caption = 'Adicionar Golpe'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWhite
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnActivate = FormActivate
  OnCanResize = FormCanResize
  PixelsPerInch = 96
  TextHeight = 13
  object BotCima: TSpeedButton
    Left = 224
    Top = 146
    Width = 41
    Height = 41
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333000333
      3333333333777F33333333333309033333333333337F7F333333333333090333
      33333333337F7F33333333333309033333333333337F7F333333333333090333
      33333333337F7F33333333333309033333333333FF7F7FFFF333333000090000
      3333333777737777F333333099999990333333373F3333373333333309999903
      333333337F33337F33333333099999033333333373F333733333333330999033
      3333333337F337F3333333333099903333333333373F37333333333333090333
      33333333337F7F33333333333309033333333333337373333333333333303333
      333333333337F333333333333330333333333333333733333333}
    NumGlyphs = 2
    OnClick = BotCimaClick
  end
  object BotBaixo: TSpeedButton
    Left = 224
    Top = 191
    Width = 41
    Height = 41
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333303333
      333333333337F33333333333333033333333333333373F333333333333090333
      33333333337F7F33333333333309033333333333337373F33333333330999033
      3333333337F337F33333333330999033333333333733373F3333333309999903
      333333337F33337F33333333099999033333333373333373F333333099999990
      33333337FFFF3FF7F33333300009000033333337777F77773333333333090333
      33333333337F7F33333333333309033333333333337F7F333333333333090333
      33333333337F7F33333333333309033333333333337F7F333333333333090333
      33333333337F7F33333333333300033333333333337773333333}
    NumGlyphs = 2
    OnClick = BotBaixoClick
  end
  object CBx_Nivel: TComboBox
    Left = 2
    Top = 25
    Width = 57
    Height = 21
    Color = clBlack
    ItemHeight = 13
    TabOrder = 0
    Text = '--'
    Items.Strings = (
      'TM'
      'Breed'
      '--'
      '3'
      '4'
      '5'
      '6'
      '7'
      '8'
      '9'
      '10'
      '11'
      '12'
      '13'
      '14'
      '15'
      '16'
      '17'
      '18'
      '19'
      '20'
      '21'
      '22'
      '23'
      '24'
      '25'
      '26'
      '27'
      '28'
      '29'
      '30'
      '31'
      '32'
      '33'
      '34'
      '35'
      '36'
      '37'
      '38'
      '39'
      '40'
      '41'
      '42'
      '43'
      '44'
      '45'
      '46'
      '47'
      '48'
      '49'
      '50'
      '51'
      '52'
      '53'
      '54'
      '55'
      '56'
      '57'
      '58'
      '59'
      '60'
      '61'
      '62'
      '63'
      '64'
      '65'
      '66'
      '67'
      '68'
      '69'
      '70'
      '71'
      '72'
      '73'
      '74'
      '75'
      '76'
      '77'
      '78'
      '79'
      '80'
      '81'
      '82'
      '83'
      '84'
      '85'
      '86'
      '87'
      '88'
      '89'
      '90'
      '91'
      '92'
      '93'
      '94'
      '95'
      '96'
      '97'
      '98'
      '99'
      '100')
  end
  object CBx_Golpe: TComboBox
    Left = 61
    Top = 25
    Width = 145
    Height = 21
    Color = clBlack
    DragMode = dmAutomatic
    ItemHeight = 13
    TabOrder = 1
  end
  object Edit1: TEdit
    Left = 2
    Top = 1
    Width = 57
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
    TabOrder = 4
    Text = 'Nível'
  end
  object Edit2: TEdit
    Left = 61
    Top = 1
    Width = 145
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
    TabOrder = 5
    Text = 'Golpe'
  end
  object Bot_adicionar: TButton
    Left = 208
    Top = 2
    Width = 81
    Height = 33
    Caption = '&Adicionar'
    TabOrder = 6
    OnClick = Bot_adicionarClick
  end
  object BotOk: TButton
    Left = 208
    Top = 74
    Width = 81
    Height = 33
    Caption = '&Ok'
    TabOrder = 7
    OnClick = BotOkClick
  end
  object BotCancel: TButton
    Left = 208
    Top = 110
    Width = 81
    Height = 33
    Caption = '&Cancelar'
    TabOrder = 8
    OnClick = BotCancelClick
  end
  object ListGolpe: TListBox
    Left = 61
    Top = 49
    Width = 145
    Height = 193
    Color = clBlack
    ItemHeight = 13
    TabOrder = 3
    OnKeyUp = ListGolpeKeyUp
    OnMouseUp = ListGolpeMouseUp
  end
  object ListNivel: TListBox
    Left = 2
    Top = 49
    Width = 57
    Height = 193
    Color = clBlack
    ItemHeight = 13
    TabOrder = 2
    OnKeyUp = ListNivelKeyUp
    OnMouseUp = ListNivelMouseUp
  end
  object Button1: TButton
    Left = 208
    Top = 38
    Width = 81
    Height = 33
    Caption = '&Deletar'
    TabOrder = 9
    OnClick = Button1Click
  end
end
