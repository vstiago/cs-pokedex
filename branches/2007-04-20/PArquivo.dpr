program PArquivo;

uses
  Forms,
  Arquivo in 'Arquivo.pas' {Form1};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
