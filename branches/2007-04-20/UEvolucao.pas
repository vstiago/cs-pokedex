unit UEvolucao;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls;

type
  TFormEvolucao = class(TForm)
    CBx_De: TComboBox;
    CBx_Para: TComboBox;
    CBx_ind: TComboBox;
    Ed_como: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit4: TEdit;
    Edit5: TEdit;
    Bot_Novo: TButton;
    Bot_Gravar: TButton;
    procedure FormActivate(Sender: TObject);
    procedure Bot_NovoClick(Sender: TObject);
    procedure CBx_indChange(Sender: TObject);
    procedure Bot_GravarClick(Sender: TObject);
    procedure FormCanResize(Sender: TObject; var NewWidth,
      NewHeight: Integer; var Resize: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormEvolucao: TFormEvolucao;

implementation
Uses UPokemon;

{$R *.DFM}

procedure TFormEvolucao.FormActivate(Sender: TObject);
var i,c:integer;
begin
  CBx_ind.Clear;
  CBx_De.Clear;
  CBx_Para.Clear;
  c:=filesize(AEvolucao);
  for i:=1 to c do begin
    CBx_ind.Items.Add(inttostr(i))
  end;
  seek(APokemon,0);
  while not eof(APokemon) do begin
    read(APokemon,Pokemon);
    CBx_De.Items.Add(pokemon.nome);
    CBx_Para.Items.Add(pokemon.nome)
  end
end;

procedure TFormEvolucao.Bot_NovoClick(Sender: TObject);
begin
  CBx_ind.Items.Add(inttostr(cbx_ind.Items.Capacity+1));
  seek(AEvolucao,filesize(AEvolucao));
  Evolucao.de:=0;
  Evolucao.para:=0;
  Evolucao.como:='';
  write(AEvolucao,Evolucao);
  CBx_ind.ItemIndex:=cbx_ind.Items.Capacity-1;
  CBx_De.ItemIndex:=0;
  CBx_Para.ItemIndex:=0;
  Ed_como.Text:='';
end;

procedure TFormEvolucao.CBx_indChange(Sender: TObject);
begin
 seek(AEvolucao,CBx_ind.ItemIndex);
 read(AEvolucao,Evolucao);
 CBx_De.ItemIndex:=Evolucao.de;
 CBx_Para.ItemIndex:=Evolucao.para;
 Ed_como.Text:=Evolucao.como;
end;

procedure TFormEvolucao.Bot_GravarClick(Sender: TObject);
begin
  seek(AEvolucao,strtoint(CBx_ind.Text)-1);
  Evolucao.de:=CBx_De.Items.IndexOf(CBx_De.Text);
  Evolucao.para:=CBx_Para.Items.IndexOf(CBx_Para.Text);
  Evolucao.como:=Ed_como.Text;
  write(AEvolucao,Evolucao);
end;

procedure TFormEvolucao.FormCanResize(Sender: TObject; var NewWidth,
  NewHeight: Integer; var Resize: Boolean);
begin
  resize:=false;
end;

end.
