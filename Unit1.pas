unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, RegExpr;

type
  TForm1 = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Label1: TLabel;
    Label2: TLabel;
    Edit2: TMemo;
    Edit1: TMemo;
    Label3: TLabel;
    Label4: TLabel;
    Memo1: TMemo;
    Memo2: TMemo;
    Button3: TButton;
    Button4: TButton;
    Label5: TLabel;
    btnRepalce: TButton;
    CheckBox1: TCheckBox;
    btnCurrMatch: TButton;
    procedure btnCurrMatchClick(Sender: TObject);
    procedure btnRepalceClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
  private
    FRgr: TRegExpr;
    function DoSearch(AbCycleSearch: Boolean): Boolean;
    procedure DoShowMatchInfo;
    procedure ShowError;
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.btnCurrMatchClick(Sender: TObject);
begin
  ShowMessage(FRgr.Match[0]);
end;

procedure TForm1.btnRepalceClick(Sender: TObject);
begin
  FRgr.Expression := Trim(Memo1.Text);
  Edit2.Text := FRgr.Replace(Trim(Edit1.Text), Trim(Memo2.Text), CheckBox1.Checked);
//  FRgr.Substitute()
  {if not FRgr.Exec(Edit1.Text) then
  begin
    ShowMessage('No Match!');
    Exit;
  end; // }
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  FRgr.Free;
end;

procedure TForm1.ShowError;
begin
  ShowMessage('No Match!');
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  FRgr := TRegExpr.Create;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
  if DoSearch(True) then
    DoShowMatchInfo
  else
    ShowError;
end;

procedure TForm1.Button2Click(Sender: TObject);
var
  I: Integer;
  msg: string;
begin
  FRgr.Expression := Trim(Memo1.Text);
  if not FRgr.Exec(Edit1.Text) then
  begin
    ShowMessage('No Match!');
    Exit;
  end;
end;

procedure TForm1.Button3Click(Sender: TObject);
begin
  if not DoSearch(True) then
    ShowError;
end;

procedure TForm1.Button4Click(Sender: TObject);
var
  nSum: Integer;
begin
  nSum := 0;
  Edit1.SelLength := 0;
  while DoSearch(False) do Inc(nSum);
  Edit1.SelStart := Length(Edit1.Text);
  Label5.Caption := Format('∆•≈‰ ˝¡ø£∫%d', [nSum]);
end;

function TForm1.DoSearch(AbCycleSearch: Boolean): Boolean;
var
  nOffSet: Integer;
begin
  Result := False;
  FRgr.Expression := Trim(Memo1.Text);
  if not FRgr.Exec(Edit1.Text) then
    Exit;

  if Edit1.SelLength = 0 then
    nOffSet := 1
  else
    nOffSet := Edit1.SelStart + Edit1.SelLength;
  if FRgr.ExecPos(nOffSet) then
  begin
    Edit1.SelStart := FRgr.MatchPos[0] - 1;
    Edit1.SelLength := FRgr.MatchLen[0];
  end
  else if AbCycleSearch then
  begin
    Edit1.SelLength := 0;
    DoSearch(AbCycleSearch);
  end
  else
    Exit;

  Edit1.SetFocus;
  Result := True;
end;

procedure TForm1.DoShowMatchInfo;
var
  I: Integer;
  msg: string;
begin
  msg := Format('[SubExprMatchCount:%d]', [FRgr.SubExprMatchCount]);
  for I := 0 to FRgr.SubExprMatchCount do
  begin
    msg := msg + Format(#13#10'Match:%d | Value=%s | Pos=%d | Len = %d',
      [I,FRgr.Match[I], FRgr.MatchPos[I], FRgr.MatchLen[I]]);
  end;
  Edit2.Text := msg;
end;


end.
