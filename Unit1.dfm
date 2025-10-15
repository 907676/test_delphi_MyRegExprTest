object Form1: TForm1
  Left = 0
  Top = 0
  Caption = #27491#21017#34920#36798#24335
  ClientHeight = 406
  ClientWidth = 704
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 24
    Top = 27
    Width = 24
    Height = 13
    Caption = #36755#20837
  end
  object Label2: TLabel
    Left = 24
    Top = 241
    Width = 24
    Height = 13
    Caption = #36755#20986
  end
  object Label3: TLabel
    Left = 432
    Top = 27
    Width = 24
    Height = 13
    Caption = #26597#25214
  end
  object Label4: TLabel
    Left = 432
    Top = 176
    Width = 24
    Height = 13
    Caption = #26367#25442
  end
  object Label5: TLabel
    Left = 610
    Top = 283
    Width = 48
    Height = 13
    Caption = #35745#25968#32467#26524
  end
  object Button1: TButton
    Left = 432
    Top = 318
    Width = 75
    Height = 25
    Caption = #21305#37197
    TabOrder = 2
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 529
    Top = 318
    Width = 75
    Height = 25
    Caption = #26367#25442
    TabOrder = 3
    OnClick = Button2Click
  end
  object Edit2: TMemo
    Left = 80
    Top = 176
    Width = 329
    Height = 151
    TabOrder = 1
  end
  object Edit1: TMemo
    Left = 80
    Top = 24
    Width = 329
    Height = 121
    Lines.Strings = (
      'fbfx.zhhj-zm(tx:10;bm:fbfx).zhhj-zm(tx:11;bm:fbfx).zhhj'
      '[11.1:1.5]+zm(tx:10).zhhj [1.7.1]-[1.9] [1]'
      '1. '#23376#30446' '#21024#38500' FRgr.Replace'
      '[*/+-][zZ][mM]\(.*?\)\.\w+'
      '2. '#20013#25324#21495#37324' '#19968#20010#25968
      '\[(\d+(\.\d+)*)\]'
      '3. '#20013#25324#21495#37324' '#20004#20010#25968
      '\[(\d+(\.\d+)*):(\d+(\.\d+)*)\]')
    TabOrder = 0
  end
  object Memo1: TMemo
    Left = 432
    Top = 46
    Width = 264
    Height = 58
    Lines.Strings = (
      '\[(\d+(\.\d+)*)\]')
    TabOrder = 4
  end
  object Memo2: TMemo
    Left = 432
    Top = 195
    Width = 264
    Height = 58
    TabOrder = 5
  end
  object Button3: TButton
    Left = 432
    Top = 278
    Width = 75
    Height = 25
    Caption = #26597#25214
    TabOrder = 6
    OnClick = Button3Click
  end
  object Button4: TButton
    Left = 529
    Top = 278
    Width = 75
    Height = 25
    Caption = #35745#25968
    TabOrder = 7
    OnClick = Button4Click
  end
  object btnRepalce: TButton
    Left = 432
    Top = 349
    Width = 75
    Height = 25
    Caption = 'Repalce'
    TabOrder = 8
    OnClick = btnRepalceClick
  end
  object CheckBox1: TCheckBox
    Left = 464
    Top = 380
    Width = 97
    Height = 17
    Caption = 'Temp'
    Checked = True
    State = cbChecked
    TabOrder = 9
  end
  object btnCurrMatch: TButton
    Left = 529
    Top = 349
    Width = 75
    Height = 25
    Caption = 'CurrMatch'
    TabOrder = 10
    OnClick = btnCurrMatchClick
  end
end
