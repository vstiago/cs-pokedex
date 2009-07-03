unit Arquivo;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls;

type
  TForm1 = class(TForm)
    Button1: TButton;
    ProgressBar1: TProgressBar;
    ProgressBar2: TProgressBar;
    Button2: TButton;
    Memo1: TMemo;
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

type
  TPokemon = record
    foto,shiny:string[255];
    num:integer;
    nome:string[10];
    especie:string[20];
    abilid1,abilid2:byte;
    altura,peso:real;
    tipo1,tipo2:byte;
    desc,local:string[255];
    hp,ataque,defesa,velocidade,
    espataq,espdef:0..255;
    grupo1,grupo2:byte;
    machos:real;
    effort:array[0..5] of byte;
    passos:integer;
    green,red,blue,yellow,
    gold,silver,cristal,
    ruby,safira,esmeralda,
    fire,leaf,pearl,diamond:boolean;
  end;

  TGolpe = record
    nome:string[20];
    tipo,forca,acerto,pp:integer;
    desc:string[100];
  end;

  TGolpedoPokemon = record
    golpe:0..400;
    nivel:0..102;
  end;

  TAbilidade2 = record
    abil:string[15];
    descabil:string[255];
  end;
var
  pokemon:TPokemon;
  APokemon:File of TPokemon;

  Golpe:TGolpe;
  AGolpe:File of TGolpe;

  GolpedoPokemon:TGolpedoPokemon;
  AGolpedoPokemon:File of TGolpedoPokemon;

  Abilidade2:TAbilidade2;
  AAbilidade2:File of TAbilidade2;

implementation
{$R *.dfm}
var tm:array[1..50] of integer;
    hm:array[1..5] of integer;

function achasub(menor,maior:string):boolean;
var i,j:byte;
begin
  i:=0;
  if menor='' then result:=true
  else if length(maior)<length(menor) then result:=false
  else
  begin
    repeat
      j:=0;
      repeat
        i:=i+1;
      until(menor[1]=maior[i])or(i=length(maior));
      if menor[1]=maior[i] then
        repeat
          j:=j+1;
        until (j=length(menor)) or (menor[j]<>maior[i+j-1]);
    until (menor[j]=maior[i+j-1])or (i=length(maior));
    result:=menor[j]=maior[i+j-1]
  end;
end;

function indgolpe(ataque:string):integer;
begin
  seek(agolpe,0);
  ataque:=uppercase(ataque);
  repeat
    read(agolpe,golpe);
  until (ataque=golpe.nome)or eof(agolpe);
  if eof(agolpe)then indgolpe:=400
  else indgolpe:=filepos(agolpe)-1;
end;

procedure TForm1.FormCreate(Sender: TObject);
var i:integer;
begin
  memo1.Lines.LoadFromFile('pokedex1.txt');
  AssignFile(Apokemon,'Arquivos\Pokemons.tvs');
  reset(Apokemon);

  AssignFile(AGolpe,'Arquivos\Golpe.tvs');
  reset(AGolpe);

  AssignFile(AGolpedoPokemon,'Arquivos\GolpePkm.tvs');
  reset(AGolpedoPokemon);

  AssignFile(AAbilidade2,'Arquivos\Abilidad2.tvs');
  reset(AAbilidade2);
end;


procedure TForm1.Button1Click(Sender: TObject);
var
  i,j,k:integer;
  palavra,texto:string;
begin
  for i:=1 to 50 do begin
    texto:=memo1.Lines[i];
    palavra:='';
    j:=20;
    repeat
      palavra:=palavra+texto[j];
      j:=j+1;
    until texto[j+1]='-';
    tm[i]:=indgolpe(palavra);
  end;
  for i:=51 to 55 do begin
    texto:=memo1.Lines[i];
    palavra:='';
    j:=20;
    repeat
      palavra:=palavra+texto[j];
      j:=j+1;
    until texto[j+1]='-';
    hm[i-50]:=indgolpe(palavra);
  end;


  read(Apokemon,pokemon);
  for k:=1 to 150 do begin
  read(Apokemon,pokemon);
    repeat
      i:=i+1;
      texto:=memo1.Lines[i];
    until (achasub('TMs:',texto));
    seek(AGolpedoPokemon,k*100);
    repeat
      read(agolpedopokemon,golpedopokemon);
    until golpedopokemon.golpe=400;
    seek(AGolpedoPokemon,filepos(AGolpedoPokemon)-1);
    golpedopokemon.nivel:=0;

    if k<100 then j:=10
    else j:=11;

    repeat
    palavra:='';
      while j<=length(texto) do begin
        palavra:=palavra
      end;
    until achasub('HMs:',texto);

    if k<100 then j:=10
    else j:=11;
    while j<=length(texto) do begin
      if ((texto[j]=',')or(j=length(texto)-1)){and (not achasub('N',palavra))} then begin
        {golpedopokemon.golpe:=hm[strtoint(palavra)];
        {write(agolpedopokemon,golpedopokemon);}
        showmessage('Hm:'+palavra);
        palavra:='';
        j:=j+2;
      end;
      palavra:=palavra+texto[j];
      j:=j+1;
    end;
    {  golpedopokemon.golpe:=indgolpe(palavra);
      j:=length(texto)-1;
      palavra:=copy(texto,j,2);
      if palavra='/A' then golpedopokemon.nivel:=2
      else golpedopokemon.nivel:=strtoint(palavra);
      {showmessage(inttostr(golpedopokemon.nivel));
      write(agolpedopokemon,golpedopokemon);
    i:=i+1;
    texto:=memo1.Lines[i];}
  ProgressBar1.Position:=ProgressBar1.Position+1;
  end;
end;

procedure TForm1.Button2Click(Sender: TObject);
var i:integer;
begin
  seek(apokemon,1);
  repeat
    read(apokemon,pokemon);
    pokemon.foto:='Imagens\'+pokemon.nome+'.bmp';
    seek(apokemon,filepos(apokemon)-1);
    write(apokemon,pokemon);
  until eof(apokemon)
end;

end.


    {read(APokemon,pokemon);
    pokemon2.foto:=pokemon.foto;
    pokemon2.num:=pokemon.num;
    pokemon2.nome:=pokemon.nome;
    pokemon2.especie:=pokemon.especie;
    pokemon2.abilid1:=pokemon.abilid1+1;
    pokemon2.altura:=pokemon.altura;
    pokemon2.peso:=pokemon.peso;
    pokemon2.tipo1:=pokemon.tipo1;
    pokemon2.tipo2:=pokemon.tipo2;
    pokemon2.desc:=pokemon.desc;
    pokemon2.hp:=pokemon.hp;
    pokemon2.ataque:=pokemon.ataque;
    pokemon2.defesa:=pokemon.defesa;
    pokemon2.velocidade:=pokemon.velocidade;
    pokemon2.espataq:=pokemon.espataq;
    pokemon2.espdef:=pokemon.espdef;
    pokemon2.green:=pokemon.green;
    pokemon2.red:=pokemon.red;
    pokemon2.blue:=pokemon.blue;
    pokemon2.yellow:=pokemon.yellow;
    pokemon2.gold:=pokemon.gold;
    pokemon2.silver:=pokemon.silver;
    pokemon2.cristal:=pokemon.cristal;
    pokemon2.ruby:=pokemon.ruby;
    pokemon2.safira:=pokemon.safira;
    write(APokemon2,pokemon2);}

