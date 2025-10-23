object Futama: TFutama
  Left = 216
  Top = 120
  Width = 1091
  Height = 606
  Caption = 'Report n Confirm'
  Color = 15789806
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnCreate = FormCreate
  DesignSize = (
    1075
    567)
  PixelsPerInch = 96
  TextHeight = 13
  object Bevel1: TBevel
    Left = 0
    Top = 49
    Width = 1075
    Height = 5
    Align = alTop
    Shape = bsFrame
    Style = bsRaised
  end
  object Bevel4: TBevel
    Left = 0
    Top = 543
    Width = 1075
    Height = 5
    Align = alBottom
    Shape = bsFrame
    Style = bsRaised
  end
  object Shape2: TShape
    Left = 3
    Top = 221
    Width = 1077
    Height = 33
    Anchors = [akLeft, akRight]
    Brush.Color = 12747100
    Pen.Style = psClear
  end
  object Shape3: TShape
    Left = 3
    Top = 256
    Width = 1077
    Height = 8
    Anchors = [akLeft, akRight]
    Brush.Color = 12747100
    Pen.Style = psClear
  end
  object Label4: TLabel
    Left = 414
    Top = 232
    Width = 255
    Height = 13
    Anchors = []
    Caption = 'R e p o r t   P o s t p a i d   P r e p a i d  N o n t a g l i s'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 13738115
    Font.Height = -12
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    Transparent = True
  end
  object Label5: TLabel
    Left = 6
    Top = 0
    Width = 100
    Height = 13
    Caption = 'Ver 19.00 @2016'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNone
    Font.Height = -7
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object ledFrom1: TLabeledEdit
    Left = 680
    Top = 108
    Width = 193
    Height = 21
    EditLabel.Width = 23
    EditLabel.Height = 13
    EditLabel.Caption = 'From'
    TabOrder = 2
    Visible = False
  end
  object B01: TBitBtn
    Left = 736
    Top = 5
    Width = 97
    Height = 36
    Caption = 'KonFirmasi Rekon'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    Visible = False
    OnClick = B1Click
  end
  object B05: TBitBtn
    Left = 752
    Top = 11
    Width = 177
    Height = 29
    Caption = 'Laporan Intern'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
    Visible = False
    OnClick = B1Click
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 1075
    Height = 49
    Align = alTop
    Alignment = taLeftJustify
    BevelOuter = bvNone
    Color = 10117684
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    object Label9: TLabel
      Left = 10
      Top = 14
      Width = 464
      Height = 22
      Caption = 'Laporan Intern dan Konfirmasi Getway/Bank (H2H)'
      Font.Charset = ANSI_CHARSET
      Font.Color = 12747100
      Font.Height = -19
      Font.Name = 'Quest Font'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = True
    end
    object Label6: TLabel
      Left = 3
      Top = 38
      Width = 68
      Height = 7
      Caption = 'Ver. 19.02 @05-2017'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = cl3DLight
      Font.Height = -7
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object Panel18: TPanel
      Left = 576
      Top = 0
      Width = 499
      Height = 49
      Align = alRight
      BevelOuter = bvNone
      Color = clWhite
      TabOrder = 0
      DesignSize = (
        499
        49)
      object LJuser: TLabel
        Left = 39
        Top = 5
        Width = 139
        Height = 13
        Anchors = [akTop, akRight]
        Caption = 'Pilih acount email PLN anda :'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8404992
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentColor = False
        ParentFont = False
        Transparent = True
      end
      object LJpass: TLabel
        Left = 244
        Top = 5
        Width = 46
        Height = 13
        Anchors = [akTop, akRight]
        Caption = 'Password'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8404992
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentColor = False
        ParentFont = False
        Transparent = True
      end
      object ledFrom: TComboBox
        Left = 40
        Top = 17
        Width = 194
        Height = 21
        Cursor = crHandPoint
        BevelInner = bvLowered
        BevelKind = bkFlat
        BevelOuter = bvSpace
        Anchors = [akTop, akRight]
        ItemHeight = 13
        TabOrder = 0
        Items.Strings = (
          'rekonsiliasi@pln.co.id'
          'adi.setiadi@iconplnco.id')
      end
      object Epass: TEdit
        Left = 241
        Top = 17
        Width = 169
        Height = 21
        Cursor = crArrow
        Anchors = [akTop, akRight]
        BevelInner = bvLowered
        BevelKind = bkFlat
        BevelOuter = bvSpace
        BorderStyle = bsNone
        PasswordChar = '#'
        TabOrder = 1
      end
      object BitBtn2: TBitBtn
        Left = 8
        Top = 39
        Width = 57
        Height = 24
        Caption = 'xxx'
        TabOrder = 2
        Visible = False
        OnClick = BitBtn2Click
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFF
          FFFFFF008080000000008080808080FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFF00808000000000000000808000808000000000
          0000008080008080008080FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000000000
          00808000FFFF00808000808000808000000000FFFF00FFFF008080FFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFF00000000808000FFFF00FFFF00808000808000008000
          000000FFFF00FFFF008080008080008080FFFFFFFFFFFFFFFFFF00000000FFFF
          00808000FFFF00808000808000008000000000000000FFFFC0C0C000FFFF0080
          80FFFFFFFFFFFFFFFFFF00000000808000FFFF00FFFF00808000808000000000
          000000000000000000FFFFC0C0C0008080008080000000C0C0C000000000FFFF
          00808000FFFF00FFFF00808000808000808000008000000000000000FFFF00FF
          FF00FFFF00FFFF00000000000000808000FFFF00FFFF00FFFF00FFFF00FFFF00
          808000808000808000000000808000FFFF00808000FFFF00FFFF00808000FFFF
          00FFFF00000080808000FFFF00FFFF00FFFF00FFFF008080000000C0C0C00080
          8000808000808000FFFFFFFFFF008080000000C0C0C080808000FFFF00FFFF80
          808080808000FFFF00000000FFFF00FFFF00808000FFFF00FFFFFFFFFFFFFFFF
          000000C0C0C080808000808000FFFF000000C0C0C0808080C0C0C0008080C0C0
          C000FFFF00FFFF008080FFFFFFFFFFFF000000C0C0C0808080FFFFFF00808000
          0000C0C0C0808080FFFFFFC0C0C0808080008080808080C0C0C0FFFFFFFFFFFF
          808080C0C0C0808080808080FFFFFF000000FFFFFF808080FFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC0C0C0000000C0C0C080808000000080
          8080FFFFFF808080FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFF808080C0C0C0C0C0C0FFFFFFFFFFFF808080C0C0C0FFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC0C0C080808080808080808080
          8080C0C0C0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
      end
      object Blog: TBitBtn
        Left = 416
        Top = 16
        Width = 73
        Height = 23
        Caption = 'Login'
        TabOrder = 3
        OnClick = BlogClick
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFF
          FFFFFF008080000000008080808080FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFF00808000000000000000808000808000000000
          0000008080008080008080FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000000000
          00808000FFFF00808000808000808000000000FFFF00FFFF008080FFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFF00000000808000FFFF00FFFF00808000808000008000
          000000FFFF00FFFF008080008080008080FFFFFFFFFFFFFFFFFF00000000FFFF
          00808000FFFF00808000808000008000000000000000FFFFC0C0C000FFFF0080
          80FFFFFFFFFFFFFFFFFF00000000808000FFFF00FFFF00808000808000000000
          000000000000000000FFFFC0C0C0008080008080000000C0C0C000000000FFFF
          00808000FFFF00FFFF00808000808000808000008000000000000000FFFF00FF
          FF00FFFF00FFFF00000000000000808000FFFF00FFFF00FFFF00FFFF00FFFF00
          808000808000808000000000808000FFFF00808000FFFF00FFFF00808000FFFF
          00FFFF00000080808000FFFF00FFFF00FFFF00FFFF008080000000C0C0C00080
          8000808000808000FFFFFFFFFF008080000000C0C0C080808000FFFF00FFFF80
          808080808000FFFF00000000FFFF00FFFF00808000FFFF00FFFFFFFFFFFFFFFF
          000000C0C0C080808000808000FFFF000000C0C0C0808080C0C0C0008080C0C0
          C000FFFF00FFFF008080FFFFFFFFFFFF000000C0C0C0808080FFFFFF00808000
          0000C0C0C0808080FFFFFFC0C0C0808080008080808080C0C0C0FFFFFFFFFFFF
          808080C0C0C0808080808080FFFFFF000000FFFFFF808080FFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC0C0C0000000C0C0C080808000000080
          8080FFFFFF808080FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFF808080C0C0C0C0C0C0FFFFFFFFFFFF808080C0C0C0FFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC0C0C080808080808080808080
          8080C0C0C0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 548
    Width = 1075
    Height = 19
    Panels = <
      item
        Alignment = taRightJustify
        Text = 'Ver 19.00@2016        '
        Width = 50
      end>
  end
  object Button1: TButton
    Left = 872
    Top = 56
    Width = 17
    Height = 25
    Caption = 'Button1'
    TabOrder = 5
    Visible = False
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 824
    Top = 54
    Width = 25
    Height = 17
    Caption = 'Button2'
    TabOrder = 6
    Visible = False
    OnClick = Button2Click
  end
  object PGutama: TPageControl
    Left = 0
    Top = 54
    Width = 1075
    Height = 489
    ActivePage = TabSheet2
    Align = alClient
    TabOrder = 7
    Visible = False
    object TabSheet1: TTabSheet
      Caption = 'Parameter'
      object Panel6: TPanel
        Left = 0
        Top = 0
        Width = 1067
        Height = 129
        Align = alTop
        BevelInner = bvSpace
        BevelOuter = bvLowered
        Color = 15390152
        TabOrder = 0
        object Label3: TLabel
          Left = 11
          Top = 27
          Width = 83
          Height = 13
          Caption = 'Pilih Channel :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Pemail: TPanel
          Left = 2
          Top = 67
          Width = 1063
          Height = 41
          Align = alBottom
          BevelInner = bvSpace
          BevelOuter = bvLowered
          Color = 7445891
          TabOrder = 0
          DesignSize = (
            1063
            41)
          object Shape4: TShape
            Left = 2
            Top = 2
            Width = 1059
            Height = 37
            Align = alClient
            Brush.Color = 12747100
          end
          object SpeedButton1: TSpeedButton
            Left = 931
            Top = 9
            Width = 127
            Height = 24
            Cursor = crHandPoint
            Anchors = [akTop, akRight]
            Caption = 'Simpan'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            OnClick = SpeedButton1Click
          end
          object Edit_email: TLabeledEdit
            Left = 133
            Top = 9
            Width = 785
            Height = 24
            Anchors = [akLeft, akTop, akRight]
            BevelInner = bvSpace
            BevelKind = bkFlat
            BorderStyle = bsNone
            EditLabel.Width = 110
            EditLabel.Height = 16
            EditLabel.Caption = 'Alamat Email Baru'
            EditLabel.Font.Charset = DEFAULT_CHARSET
            EditLabel.Font.Color = clWhite
            EditLabel.Font.Height = -13
            EditLabel.Font.Name = 'MS Sans Serif'
            EditLabel.Font.Style = []
            EditLabel.ParentFont = False
            EditLabel.Transparent = True
            LabelPosition = lpLeft
            LabelSpacing = 10
            TabOrder = 0
          end
        end
        object RPchannel: TComboBox
          Left = 134
          Top = 23
          Width = 243
          Height = 21
          ItemHeight = 13
          TabOrder = 1
          OnChange = CBChannel_DISTChange
          Items.Strings = (
            'ARTAJASA'
            'JBT'
            'JTL'
            'FM'
            'SYB'
            'GSP'
            'VSI'
            'MGK')
        end
        object Panel7: TPanel
          Left = 2
          Top = 108
          Width = 1063
          Height = 19
          Align = alBottom
          Alignment = taLeftJustify
          BevelInner = bvSpace
          BevelOuter = bvLowered
          Caption = 
            '   Gunakan tanda pemisah " ; " Jika Alamat Email Lebih dari Satu' +
            ', OK !'
          Font.Charset = ANSI_CHARSET
          Font.Color = 12747100
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsItalic]
          ParentFont = False
          TabOrder = 2
        end
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Email Terpusat'
      ImageIndex = 1
      DesignSize = (
        1067
        461)
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 265
        Height = 461
        Align = alLeft
        BevelInner = bvLowered
        BevelOuter = bvSpace
        Color = 14124371
        TabOrder = 0
        DesignSize = (
          265
          461)
        object Label2: TLabel
          Left = 8
          Top = 4
          Width = 55
          Height = 13
          Caption = 'Channel :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object GroupBox3: TGroupBox
          Left = 8
          Top = 50
          Width = 249
          Height = 95
          Caption = '  TanggaL Trans   '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          object Label1: TLabel
            Left = 13
            Top = 46
            Width = 20
            Height = 13
            Caption = 's/d'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWhite
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object date_trans_awal: TDateTimePicker
            Left = 7
            Top = 22
            Width = 159
            Height = 21
            Date = 39771.838402777780000000
            Time = 39771.838402777780000000
            Color = clWhite
            TabOrder = 0
          end
          object date_trans_akhir: TDateTimePicker
            Left = 7
            Top = 62
            Width = 159
            Height = 21
            Date = 39771.838402777780000000
            Time = 39771.838402777780000000
            TabOrder = 1
          end
        end
        object Rchannel: TComboBox
          Left = 9
          Top = 19
          Width = 249
          Height = 21
          Cursor = crHandPoint
          DropDownCount = 11
          ItemHeight = 13
          TabOrder = 1
          OnChange = RchannelChange
        end
        object Rproduk: TRadioGroup
          Left = 8
          Top = 150
          Width = 249
          Height = 118
          Caption = '  Produk  '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Items.Strings = (
            'POSTPAID'
            'PREPAID'
            'NONTAGLIS')
          ParentFont = False
          TabOrder = 2
        end
        object RTindakan: TRadioGroup
          Left = 8
          Top = 270
          Width = 249
          Height = 118
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Items.Strings = (
            'LAPORAN INTERN'
            'LAPORAN INTERN ANAK PERUSAHAAN'
            'KONFIRMASI GETWAY / BANK')
          ParentFont = False
          TabOrder = 3
          OnClick = RTindakanClick
        end
        object BitBtn1: TBitBtn
          Left = 8
          Top = 405
          Width = 249
          Height = 33
          Caption = 'Lihat Isi Email'
          Default = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 8404992
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 4
          OnClick = BitBtn1Click
        end
        object ledHost: TLabeledEdit
          Left = 4
          Top = 526
          Width = 202
          Height = 21
          BevelKind = bkFlat
          BevelOuter = bvRaised
          BorderStyle = bsNone
          EditLabel.Width = 93
          EditLabel.Height = 13
          EditLabel.Caption = 'Host (SMTP server)'
          ReadOnly = True
          TabOrder = 5
          Text = 'JABARMAIL.jabar.corp.pln.co.id'
          Visible = False
        end
        object StatusMemo: TMemo
          Left = 4
          Top = 552
          Width = 255
          Height = 108
          Anchors = [akLeft, akTop, akRight]
          BevelInner = bvLowered
          BevelKind = bkFlat
          BevelOuter = bvSpace
          BorderStyle = bsNone
          Lines.Strings = (
            'S'
            't'
            'a'
            't'
            'u'
            's'
            '.'
            '.'
            '.')
          ScrollBars = ssVertical
          TabOrder = 6
          Visible = False
        end
        object CBANAK: TComboBox
          Left = 16
          Top = 322
          Width = 225
          Height = 21
          ItemHeight = 13
          TabOrder = 7
          Visible = False
          Items.Strings = (
            'BATAM'
            'TARAKAN')
        end
      end
      object MemoFinal_report1: TMemo
        Left = 440
        Top = 191
        Width = 468
        Height = 199
        Anchors = [akLeft, akTop, akRight, akBottom]
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Courier New'
        Font.Style = []
        ParentFont = False
        ScrollBars = ssBoth
        TabOrder = 1
        Visible = False
        WordWrap = False
      end
      object Panel13: TPanel
        Left = 265
        Top = 0
        Width = 802
        Height = 461
        Align = alClient
        BevelInner = bvLowered
        BevelOuter = bvSpace
        Color = 15789806
        TabOrder = 2
        object Panel3: TPanel
          Left = 2
          Top = 2
          Width = 798
          Height = 137
          Align = alTop
          BevelInner = bvLowered
          BevelOuter = bvSpace
          Color = 12747100
          TabOrder = 0
          object Panel8: TPanel
            Left = 2
            Top = 2
            Width = 794
            Height = 67
            Align = alTop
            BevelInner = bvLowered
            BevelOuter = bvSpace
            Color = 14124371
            TabOrder = 0
            DesignSize = (
              794
              67)
            object ledCC: TLabeledEdit
              Left = 165
              Top = 34
              Width = 618
              Height = 21
              Anchors = [akLeft, akTop, akRight]
              BevelInner = bvLowered
              BevelKind = bkFlat
              BevelOuter = bvSpace
              BorderStyle = bsNone
              EditLabel.Width = 20
              EditLabel.Height = 13
              EditLabel.Caption = 'CC :'
              EditLabel.Font.Charset = DEFAULT_CHARSET
              EditLabel.Font.Color = clWhite
              EditLabel.Font.Height = -11
              EditLabel.Font.Name = 'MS Sans Serif'
              EditLabel.Font.Style = []
              EditLabel.ParentFont = False
              LabelPosition = lpLeft
              LabelSpacing = 30
              TabOrder = 0
            end
            object ledTo: TLabeledEdit
              Left = 165
              Top = 7
              Width = 618
              Height = 21
              Anchors = [akLeft, akTop, akRight]
              BevelInner = bvLowered
              BevelKind = bkFlat
              BevelOuter = bvSpace
              BorderStyle = bsNone
              EditLabel.Width = 19
              EditLabel.Height = 13
              EditLabel.Caption = 'To :'
              EditLabel.Font.Charset = DEFAULT_CHARSET
              EditLabel.Font.Color = clWhite
              EditLabel.Font.Height = -11
              EditLabel.Font.Name = 'MS Sans Serif'
              EditLabel.Font.Style = []
              EditLabel.ParentFont = False
              LabelPosition = lpLeft
              LabelSpacing = 30
              TabOrder = 1
            end
            object btnSendMail: TBitBtn
              Left = 7
              Top = 6
              Width = 97
              Height = 54
              Caption = 'Send Mail'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = 6312785
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              TabOrder = 2
              OnClick = btnSendMailClick
              Glyph.Data = {
                76010000424D7601000000000000760000002800000020000000100000000100
                04000000000000010000120B0000120B00001000000000000000000000000000
                800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
                000037777777777777770FFFFFFFFFFFFFF07F3333FFF33333370FFFF777FFFF
                FFF07F333777333333370FFFFFFFFFFFFFF07F3333FFFFFF33370FFFF7777BBF
                FFF07F333777777F3FF70FFFFFFFB9BF1CC07F3FFF337F7377770F777FFFB99B
                C1C07F7773337F377F370FFFFFFFB9BBC1C07FFFFFFF7F337FF700000077B999
                B000777777777F33777733337377B9999B33333F733373F337FF3377377B99BB
                9BB33377F337F377377F3737377B9B79B9B737F73337F7F7F37F33733777BB7B
                BBB73373333377F37F3737333777BB777B9B3733333377F337F7333333777B77
                77BB3333333337333377333333333777337B3333333333333337}
              NumGlyphs = 2
            end
          end
          object Panel9: TPanel
            Left = 2
            Top = 69
            Width = 794
            Height = 66
            Align = alBottom
            BevelInner = bvLowered
            BevelOuter = bvSpace
            Color = 14124371
            TabOrder = 1
            DesignSize = (
              794
              66)
            object ledAttachment: TLabeledEdit
              Left = 72
              Top = 36
              Width = 672
              Height = 21
              Anchors = [akLeft, akTop, akRight]
              BevelInner = bvSpace
              BevelKind = bkFlat
              BorderStyle = bsNone
              EditLabel.Width = 54
              EditLabel.Height = 13
              EditLabel.Caption = 'Attachment'
              EditLabel.Font.Charset = DEFAULT_CHARSET
              EditLabel.Font.Color = clWhite
              EditLabel.Font.Height = -11
              EditLabel.Font.Name = 'MS Sans Serif'
              EditLabel.Font.Style = []
              EditLabel.ParentFont = False
              EditLabel.WordWrap = True
              LabelPosition = lpLeft
              LabelSpacing = 10
              TabOrder = 0
            end
            object ledSubject: TLabeledEdit
              Left = 73
              Top = 8
              Width = 711
              Height = 22
              Anchors = [akLeft, akTop, akRight]
              BevelInner = bvSpace
              BevelKind = bkFlat
              BevelOuter = bvRaised
              BiDiMode = bdLeftToRight
              BorderStyle = bsNone
              EditLabel.Width = 36
              EditLabel.Height = 13
              EditLabel.BiDiMode = bdLeftToRight
              EditLabel.Caption = 'Subject'
              EditLabel.Font.Charset = DEFAULT_CHARSET
              EditLabel.Font.Color = clWhite
              EditLabel.Font.Height = -11
              EditLabel.Font.Name = 'MS Sans Serif'
              EditLabel.Font.Style = []
              EditLabel.ParentBiDiMode = False
              EditLabel.ParentFont = False
              EditLabel.Transparent = True
              LabelPosition = lpLeft
              LabelSpacing = 10
              ParentBiDiMode = False
              TabOrder = 1
            end
            object btnAttachment: TBitBtn
              Left = 755
              Top = 36
              Width = 34
              Height = 21
              Anchors = [akTop, akRight]
              Caption = '...'
              TabOrder = 2
              OnClick = btnAttachmentClick
            end
          end
        end
        object MemoFinal_report: TRichEdit
          Left = 2
          Top = 148
          Width = 798
          Height = 311
          Align = alClient
          BevelInner = bvSpace
          BevelKind = bkFlat
          BorderStyle = bsNone
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          ParentFont = False
          ScrollBars = ssBoth
          TabOrder = 1
          WordWrap = False
        end
        object Panel16: TPanel
          Left = 2
          Top = 139
          Width = 798
          Height = 9
          Align = alTop
          BevelInner = bvLowered
          BevelOuter = bvSpace
          Color = 15789806
          TabOrder = 2
        end
      end
    end
    object TabSheet3: TTabSheet
      Caption = 'Email Distribusi'
      ImageIndex = 2
      object Panel4: TPanel
        Left = 0
        Top = 0
        Width = 212
        Height = 461
        Align = alLeft
        BevelInner = bvLowered
        BevelOuter = bvSpace
        Color = 12747100
        TabOrder = 0
        DesignSize = (
          212
          461)
        object Label10: TLabel
          Left = 8
          Top = 54
          Width = 55
          Height = 13
          Caption = 'Channel :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label16: TLabel
          Left = 8
          Top = 5
          Width = 61
          Height = 13
          Caption = 'Distribusi :'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object GroupBox1: TGroupBox
          Left = 8
          Top = 104
          Width = 193
          Height = 95
          Caption = '   TanggaL Trans   '
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          object Label11: TLabel
            Left = 13
            Top = 45
            Width = 20
            Height = 13
            Caption = 's/d'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWhite
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object date_trans_awal_dist: TDateTimePicker
            Left = 7
            Top = 22
            Width = 159
            Height = 21
            Date = 39771.838402777780000000
            Time = 39771.838402777780000000
            Color = clWhite
            TabOrder = 0
          end
          object date_trans_akhir_dist: TDateTimePicker
            Left = 7
            Top = 62
            Width = 159
            Height = 21
            Date = 39771.838402777780000000
            Time = 39771.838402777780000000
            TabOrder = 1
          end
        end
        object CBChannel_DIST: TComboBox
          Left = 9
          Top = 70
          Width = 192
          Height = 21
          ItemHeight = 13
          TabOrder = 1
          OnChange = CBChannel_DISTChange
          Items.Strings = (
            'ARTAJASA'
            'JBT'
            'JTL'
            'FM'
            'SYB'
            'GSP'
            'VSI'
            'NR'
            'ST'
            'MGK')
        end
        object RadioGroup1: TRadioGroup
          Left = 8
          Top = 205
          Width = 193
          Height = 76
          Caption = '  Produk  '
          Items.Strings = (
            'POSTPAID'
            'PREPAID'
            'NONTAGLIST')
          TabOrder = 2
          Visible = False
        end
        object RTindakan_DIST: TRadioGroup
          Left = 8
          Top = 203
          Width = 193
          Height = 78
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Items.Strings = (
            'LAPORAN INTERN'
            'KONFIRMASI GETWAY/BANK')
          ParentFont = False
          TabOrder = 3
        end
        object BTNlihat_DIST: TBitBtn
          Left = 8
          Top = 288
          Width = 193
          Height = 33
          Caption = 'Lihat Isi Email'
          Default = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 8404992
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 4
          OnClick = BTNlihat_DISTClick
        end
        object LabeledEdit1: TLabeledEdit
          Left = 4
          Top = 414
          Width = 202
          Height = 21
          BevelKind = bkFlat
          BevelOuter = bvRaised
          BorderStyle = bsNone
          EditLabel.Width = 93
          EditLabel.Height = 13
          EditLabel.Caption = 'Host (SMTP server)'
          ReadOnly = True
          TabOrder = 5
          Text = 'JABARMAIL.jabar.corp.pln.co.id'
        end
        object Memo1: TMemo
          Left = 4
          Top = 438
          Width = 202
          Height = 93
          Anchors = [akLeft, akTop, akRight, akBottom]
          BevelInner = bvLowered
          BevelKind = bkFlat
          BevelOuter = bvSpace
          BorderStyle = bsNone
          Lines.Strings = (
            'S'
            't'
            'a'
            't'
            'u'
            's'
            '.'
            '.'
            '.'
            '')
          ScrollBars = ssVertical
          TabOrder = 6
        end
        object CBdist: TComboBox
          Left = 8
          Top = 20
          Width = 193
          Height = 21
          ItemHeight = 13
          TabOrder = 7
          Items.Strings = (
            'JATIM'
            'KALTIM'
            'LAMPUNG'
            'NTT'
            'SUMUT'
            'SUMBAR')
        end
      end
      object Panel10: TPanel
        Left = 216
        Top = 0
        Width = 851
        Height = 461
        Align = alClient
        BevelInner = bvLowered
        BevelOuter = bvSpace
        Color = 15789806
        TabOrder = 1
        object Panel5: TPanel
          Left = 2
          Top = 2
          Width = 847
          Height = 137
          Align = alTop
          BevelInner = bvLowered
          BevelOuter = bvSpace
          Color = 12747100
          TabOrder = 0
          object Panel11: TPanel
            Left = 2
            Top = 2
            Width = 843
            Height = 64
            Align = alTop
            BevelInner = bvLowered
            BevelOuter = bvSpace
            Color = 12747100
            TabOrder = 0
            DesignSize = (
              843
              64)
            object Led_cc_dist: TLabeledEdit
              Left = 172
              Top = 34
              Width = 655
              Height = 21
              Anchors = [akLeft, akTop, akRight]
              BevelInner = bvSpace
              BevelKind = bkFlat
              BorderStyle = bsNone
              EditLabel.Width = 20
              EditLabel.Height = 13
              EditLabel.Caption = 'CC :'
              EditLabel.Font.Charset = DEFAULT_CHARSET
              EditLabel.Font.Color = clWhite
              EditLabel.Font.Height = -11
              EditLabel.Font.Name = 'MS Sans Serif'
              EditLabel.Font.Style = []
              EditLabel.ParentFont = False
              LabelPosition = lpLeft
              LabelSpacing = 30
              TabOrder = 0
            end
            object Led_to_dist: TLabeledEdit
              Left = 172
              Top = 7
              Width = 654
              Height = 21
              Anchors = [akLeft, akTop, akRight]
              BevelInner = bvSpace
              BevelKind = bkFlat
              BorderStyle = bsNone
              EditLabel.Width = 19
              EditLabel.Height = 13
              EditLabel.Caption = 'To :'
              EditLabel.Font.Charset = DEFAULT_CHARSET
              EditLabel.Font.Color = 15789806
              EditLabel.Font.Height = -11
              EditLabel.Font.Name = 'MS Sans Serif'
              EditLabel.Font.Style = []
              EditLabel.ParentFont = False
              LabelPosition = lpLeft
              LabelSpacing = 30
              TabOrder = 1
            end
            object BTNsend_DIST: TBitBtn
              Left = 6
              Top = 6
              Width = 97
              Height = 54
              Caption = 'Send Mail'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = 8404992
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              TabOrder = 2
              OnClick = BTNsend_DISTClick
              Glyph.Data = {
                76010000424D7601000000000000760000002800000020000000100000000100
                04000000000000010000120B0000120B00001000000000000000000000000000
                800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
                000037777777777777770FFFFFFFFFFFFFF07F3333FFF33333370FFFF777FFFF
                FFF07F333777333333370FFFFFFFFFFFFFF07F3333FFFFFF33370FFFF7777BBF
                FFF07F333777777F3FF70FFFFFFFB9BF1CC07F3FFF337F7377770F777FFFB99B
                C1C07F7773337F377F370FFFFFFFB9BBC1C07FFFFFFF7F337FF700000077B999
                B000777777777F33777733337377B9999B33333F733373F337FF3377377B99BB
                9BB33377F337F377377F3737377B9B79B9B737F73337F7F7F37F33733777BB7B
                BBB73373333377F37F3737333777BB777B9B3733333377F337F7333333777B77
                77BB3333333337333377333333333777337B3333333333333337}
              NumGlyphs = 2
            end
          end
          object Panel12: TPanel
            Left = 2
            Top = 66
            Width = 843
            Height = 69
            Align = alBottom
            BevelInner = bvLowered
            BevelOuter = bvSpace
            Color = 12747100
            TabOrder = 1
            DesignSize = (
              843
              69)
            object BitBtn3: TBitBtn
              Left = 792
              Top = 40
              Width = 34
              Height = 21
              Anchors = [akTop, akRight]
              Caption = '...'
              TabOrder = 0
            end
            object Led_atc_dist: TLabeledEdit
              Left = 76
              Top = 40
              Width = 710
              Height = 21
              Anchors = [akLeft, akTop, akRight]
              BevelInner = bvSpace
              BevelKind = bkFlat
              BorderStyle = bsNone
              EditLabel.Width = 54
              EditLabel.Height = 13
              EditLabel.Caption = 'Attachment'
              EditLabel.Font.Charset = DEFAULT_CHARSET
              EditLabel.Font.Color = clWhite
              EditLabel.Font.Height = -11
              EditLabel.Font.Name = 'MS Sans Serif'
              EditLabel.Font.Style = []
              EditLabel.ParentFont = False
              EditLabel.WordWrap = True
              LabelPosition = lpLeft
              LabelSpacing = 10
              TabOrder = 1
            end
            object Led_subjek_dist: TLabeledEdit
              Left = 77
              Top = 12
              Width = 749
              Height = 22
              Anchors = [akLeft, akTop, akRight]
              BevelInner = bvSpace
              BevelKind = bkFlat
              BevelOuter = bvRaised
              BorderStyle = bsNone
              EditLabel.Width = 36
              EditLabel.Height = 13
              EditLabel.Caption = 'Subject'
              EditLabel.Font.Charset = DEFAULT_CHARSET
              EditLabel.Font.Color = clWhite
              EditLabel.Font.Height = -11
              EditLabel.Font.Name = 'MS Sans Serif'
              EditLabel.Font.Style = []
              EditLabel.ParentFont = False
              LabelPosition = lpLeft
              LabelSpacing = 10
              TabOrder = 2
            end
          end
        end
        object Memo_FN_DIST: TMemo
          Left = 2
          Top = 148
          Width = 847
          Height = 311
          Align = alClient
          BevelInner = bvLowered
          BevelKind = bkFlat
          BevelOuter = bvSpace
          BorderStyle = bsNone
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          ParentFont = False
          ScrollBars = ssBoth
          TabOrder = 1
          WordWrap = False
        end
        object Panel17: TPanel
          Left = 2
          Top = 139
          Width = 847
          Height = 9
          Align = alTop
          BevelInner = bvLowered
          BevelOuter = bvSpace
          Color = 15789806
          TabOrder = 2
        end
      end
      object Panel15: TPanel
        Left = 212
        Top = 0
        Width = 4
        Height = 461
        Align = alLeft
        BevelInner = bvLowered
        BevelOuter = bvSpace
        Color = 15789806
        TabOrder = 2
      end
    end
  end
  object MailMessage: TIdMessage
    AttachmentEncoding = 'MIME'
    BccList = <>
    CCList = <>
    Encoding = meMIME
    Recipients = <>
    ReplyTo = <>
    Left = 584
    Top = 52
  end
  object SMTP: TIdSMTP
    OnStatus = SMTPStatus
    MaxLineAction = maException
    ReadTimeout = 0
    Port = 25
    AuthenticationType = atNone
    Left = 664
    Top = 52
  end
  object AttachmentDialog: TOpenDialog
    Options = [ofReadOnly, ofHideReadOnly, ofPathMustExist, ofFileMustExist, ofEnableSizing]
    Left = 625
    Top = 52
  end
end
