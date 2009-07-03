program Pokedex;

{%TogetherDiagram 'ModelSupport_Pokedex\default.txaPackage'}

uses
  Forms,
  UPokemon in 'UPokemon.pas' {Principal},
  Sobre in 'Sobre.pas' {AboutBox},
  UGolpe in 'UGolpe.pas' {FormGolpe},
  UAddGolpe in 'UAddGolpe.pas' {AddGolpe};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TPrincipal, Principal);
  Application.CreateForm(TFormGolpe, FormGolpe);
  Application.CreateForm(TAddGolpe, AddGolpe);
  Application.Run;
end.
