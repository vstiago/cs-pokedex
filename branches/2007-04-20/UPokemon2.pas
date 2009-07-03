unit UPokemon2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, ExtCtrls, Menus, StdCtrls;

type
  TForm1 = class(TForm)
    Panel1: TPanel;
    Image1: TImage;
    MainMenu1: TMainMenu;
    Arquivo1: TMenuItem;
    Editar1: TMenuItem;
    Exibir1: TMenuItem;
    Ir1: TMenuItem;
    Ajuda1: TMenuItem;
    Golpes1: TMenuItem;
    Localizar1: TMenuItem;
    Inicio1: TMenuItem;
    Anterior1: TMenuItem;
    Proximo1: TMenuItem;
    Ultimo1: TMenuItem;
    Sobre1: TMenuItem;
    Visualizar1: TMenuItem;
    Salvar1: TMenuItem;
    Excluir1: TMenuItem;
    N1: TMenuItem;
    Sair1: TMenuItem;
    ListaPoke: TListBox;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;
type
  TPokemon = record
    foto:string[255];
    num:integer;
    nome:string[10];
    especie:string[20];
    abilid:byte;
    altura,peso:real;
    tipo1,tipo2:byte;
    desc:string[255];
    hp,ataque,defesa,velocidade,
    espataq,espdef:0..4;
    green,red,blue,yellow,
    gold,silver,cristal,
    ruby,safira:boolean;
  end;

  TGolpe = record
    nome:string[20];
    tipo,forca,acerto,pp:integer;
    desc:string[100];
  end;

  TGolpedoPokemon = record
    golpe:0..400;
    nivel:0..101;
  end;

  TTipo = record
    Tipo:string[10]
  end;

  TEvolucao = record
    de,para:integer;
    como:string[20];
  end;

  TAbilidade = record
    abil:string[15];
    descabil:string[100];
  end;

  TNature = record
    nome:string[10];
    traducao:string[15];
    acrescimo:0..4;
    decrescimo:0..4;
  end;

var
  Pokemon:TPokemon;
  APokemon:File of TPokemon;
  Form1: TForm1;

implementation

{$R *.DFM}

procedure TForm1.FormCreate(Sender: TObject);
var
  i:integer;
begin
  AssignFile(APokemon,'C:\Arquivos de Programas\Pokedex\Arquivos\Pokemons.tvs');
  reset(Apokemon);
  i:=0;
  repeat
    read(APokemon,Pokemon);
    ListaPoke.Items.Add(inttostr(i)+' - '+Pokemon.nome);
    i:=i+1;
  until Eof(APokemon);
end;

end.
