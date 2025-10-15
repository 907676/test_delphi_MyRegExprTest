program MyRegExprTest;

uses
//  madExcept,
//  madLinkDisAsm,
//  madListHardware,
//  madListProcesses,
//  madListModules,
//  ExceptionLog,
  Forms,
  Unit1 in 'Unit1.pas' {Form1},
  RegExpr in 'RegExpr.pas';

{$R *.res}

begin
  ReportMemoryLeaksOnShutdown := True;
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
