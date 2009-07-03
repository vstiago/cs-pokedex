program Pokedex2;

uses
  Forms,
  UPokemon2 in 'UPokemon2.pas' {Form1};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
