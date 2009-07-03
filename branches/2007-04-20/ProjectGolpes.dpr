program ProjectGolpes;

uses
  Forms,
  Golpes1 in 'Golpes1.pas' {Form1},
  Golpes2 in 'Golpes2.pas' {Form2};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TForm2, Form2);
  Application.Run;
end.
