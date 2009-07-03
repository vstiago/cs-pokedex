program Pokedex;

uses
  Forms,
  UPokemon in 'UPokemon.pas' {Principal},
  UNvTipo in 'UNvTipo.pas' {Form_NovoTipo},
  Sobre in 'Sobre.pas' {AboutBox},
  UGolpe in 'UGolpe.pas' {FormGolpe},
  UAddGolpe in 'UAddGolpe.pas' {AddGolpe},
  UAbilidade in 'UAbilidade.pas' {Form_Abilidade},
  UEvolucao in 'UEvolucao.pas' {FormEvolucao},
  Utopicos in 'Utopicos.pas' {Form1};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(TPrincipal, Principal);
  Application.CreateForm(TForm_NovoTipo, Form_NovoTipo);
  Application.CreateForm(TFormGolpe, FormGolpe);
  Application.CreateForm(TAddGolpe, AddGolpe);
  Application.CreateForm(TForm_Abilidade, Form_Abilidade);
  Application.CreateForm(TFormEvolucao, FormEvolucao);
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
