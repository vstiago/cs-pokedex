unit Golpes2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs;

type
  TForm2 = class(TForm)
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form2: TForm2;

implementation
uses golpes1;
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
var
  Pokemon:TPokemon;
  APokemon:File of TPokemon;
  Golpe:TGolpe;
  AGolpe:File of TGolpe;
  GolpedoPokemon:TGolpedoPokemon;
  AGolpedoPokemon:File of TGolpedoPokemon;

{$R *.DFM}

procedure TForm2.FormActivate(Sender: TObject);
var
  linha,coluna:integer;
  texto,nome:string;
begin
  AssignFile(Apokemon,'C:\Arquivos de Programas\Pokedex\Arquivos\Pokemons.tvs');
  reset(Apokemon);
  AssignFile(AGolpe,'C:\Arquivos de Programas\Pokedex\Arquivos\Golpe.tvs');
  reset(AGolpe);
  AssignFile(AGolpedoPokemon,'C:\Arquivos de Programas\Pokedex\Arquivos\GolpePkm.tvs');
  reset(AGolpedoPokemon);

  for linha:=0 to form1.Memo1.Lines.Capacity-1 do begin
    texto:=form1.Memo1.Lines[linha];
    if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
      nome:=copy(texto,5,10);
      showmessage(nome);
    end;
  end;
end;

end.
