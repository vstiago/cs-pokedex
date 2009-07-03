unit Golpes1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls;

type
  TForm1 = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    Memo1: TMemo;
    TabSheet3: TTabSheet;
    TabSheet4: TTabSheet;
    TabSheet5: TTabSheet;
    TabSheet6: TTabSheet;
    TabSheet7: TTabSheet;
    TabSheet8: TTabSheet;
    Memo2: TMemo;
    Memo3: TMemo;
    Memo4: TMemo;
    Memo5: TMemo;
    Memo6: TMemo;
    Memo7: TMemo;
    Memo8: TMemo;
    TabSheet9: TTabSheet;
    ProgressBar1: TProgressBar;
    Button1: TButton;
    Button2: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation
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
    nivel:0..101;
  end;
var
  linha,coluna:integer;
  texto,valor:string;
  procurar,virgula:boolean;

  Pokemon:TPokemon;
  APokemon:File of TPokemon;
  Golpe:TGolpe;
  AGolpe:File of TGolpe;
  GolpedoPokemon:TGolpedoPokemon;
  AGolpedoPokemon:File of TGolpedoPokemon;

{$R *.DFM}

procedure TForm1.FormCreate(Sender: TObject);
begin
  memo1.Lines.LoadFromFile('arquivos\pokedex1.txt');
{  memo2.Lines.LoadFromFile('c:\arquivos de programas\pokedex\arquivos\pokedex2.txt');
  memo3.Lines.LoadFromFile('c:\arquivos de programas\pokedex\arquivos\pokedex3.txt');
  memo4.Lines.LoadFromFile('c:\arquivos de programas\pokedex\arquivos\pokedex4.txt');
  memo5.Lines.LoadFromFile('c:\arquivos de programas\pokedex\arquivos\pokedex5.txt');
  memo6.Lines.LoadFromFile('c:\arquivos de programas\pokedex\arquivos\pokedex6.txt');
  memo7.Lines.LoadFromFile('c:\arquivos de programas\pokedex\arquivos\pokedex7.txt');
  memo8.Lines.LoadFromFile('c:\arquivos de programas\pokedex\arquivos\pokedex8.txt'); }
  AssignFile(Apokemon,'Arquivos\Pokemons2.tvs');
  reset(Apokemon);
  AssignFile(AGolpe,'Arquivos\Golpe.tvs');
  reset(AGolpe);
  AssignFile(AGolpedoPokemon,'Arquivos\GolpePkm.tvs');
  reset(AGolpedoPokemon);
end;

procedure TForm1.FormActivate(Sender: TObject);
var
  linha,coluna:integer;
  texto,nome,nome_golpe,golpe2:string;
  procurar,virgula:boolean;
begin
  Button1.Enabled:=false;

  procurar:=true;
  GolpedoPokemon.nivel:=2;

  for linha:=0 to Memo1.Lines.Capacity-1 do begin
    texto:=Memo1.Lines[linha]+' ';
    if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
      ProgressBar1.Position:=ProgressBar1.Position+1;
      procurar:=true;
      seek(APokemon,0);
      nome:='';
      coluna:=5;
      while texto[coluna]<>' ' do begin
        nome:=nome+texto[coluna];
        coluna:=coluna+1;
      end;
      repeat
        read(APokemon,Pokemon);
      until(Pokemon.nome=nome);
      seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70))
    end;

    if texto[2]='H' then procurar:=false;

    if procurar then begin
      nome_golpe:=copy(texto,34,12);
      if (nome_golpe<>'')then
        if (nome_golpe[1]<>' ') then begin
          seek(agolpe,0);
          repeat
            read(Agolpe,golpe);
            golpe2:=golpe.nome+'            ';
            setlength(golpe2,length(nome_golpe));
          until (Golpe2=nome_golpe);
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
          write(AGolpedoPokemon,GolpedoPokemon);
        end;
    end;
  end;

  for linha:=0 to Memo2.Lines.Capacity-1 do begin
    texto:=Memo2.Lines[linha]+' ';
    if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
      ProgressBar1.Position:=ProgressBar1.Position+1;
      procurar:=true;
      seek(APokemon,0);
      nome:='';
      coluna:=5;
      while texto[coluna]<>' ' do begin
        nome:=nome+texto[coluna];
        coluna:=coluna+1;
      end;
      repeat
        read(APokemon,Pokemon);
      until(Pokemon.nome=nome);
      seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70))
    end;

    if texto[2]='H' then procurar:=false;

    if procurar then begin
      nome_golpe:=copy(texto,34,12);
      if (nome_golpe<>'')then
        if (nome_golpe[1]<>' ') then begin
          seek(agolpe,0);
          repeat
            read(Agolpe,golpe);
            golpe2:=golpe.nome+'            ';
            setlength(golpe2,length(nome_golpe));
          until (Golpe2=nome_golpe);
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
          write(AGolpedoPokemon,GolpedoPokemon);
        end;
    end;
  end;

  for linha:=0 to Memo3.Lines.Capacity-1 do begin
    texto:=Memo3.Lines[linha]+' ';
    if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
      ProgressBar1.Position:=ProgressBar1.Position+1;
      procurar:=true;
      seek(APokemon,0);
      nome:='';
      coluna:=5;
      while texto[coluna]<>' ' do begin
        nome:=nome+texto[coluna];
        coluna:=coluna+1;
      end;
      repeat
        read(APokemon,Pokemon);
      until(Pokemon.nome=nome);
      seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70))
    end;

    if texto[2]='H' then procurar:=false;

    if procurar then begin
      nome_golpe:=copy(texto,34,12);
      if (nome_golpe<>'')then
        if (nome_golpe[1]<>' ') then begin
          seek(agolpe,0);
          repeat
            read(Agolpe,golpe);
            golpe2:=golpe.nome+'            ';
            setlength(golpe2,length(nome_golpe));
          until (Golpe2=nome_golpe);
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
          write(AGolpedoPokemon,GolpedoPokemon);
        end;
    end;
  end;

  for linha:=0 to Memo4.Lines.Capacity-1 do begin
    texto:=Memo4.Lines[linha]+' ';
    if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
      ProgressBar1.Position:=ProgressBar1.Position+1;
      procurar:=true;
      seek(APokemon,0);
      nome:='';
      coluna:=5;
      while texto[coluna]<>' ' do begin
        nome:=nome+texto[coluna];
        coluna:=coluna+1;
      end;
      repeat
        read(APokemon,Pokemon);
      until(Pokemon.nome=nome);
      seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70))
    end;

    if texto[2]='H' then procurar:=false;

    if procurar then begin
      nome_golpe:=copy(texto,34,12);
      if (nome_golpe<>'')then
        if (nome_golpe[1]<>' ') then begin
          seek(agolpe,0);
          repeat
            read(Agolpe,golpe);
            golpe2:=golpe.nome+'            ';
            setlength(golpe2,length(nome_golpe));
          until (Golpe2=nome_golpe);
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
          write(AGolpedoPokemon,GolpedoPokemon);
        end;
    end;
  end;

  for linha:=0 to Memo5.Lines.Capacity-1 do begin
    texto:=Memo5.Lines[linha]+' ';
    if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
      ProgressBar1.Position:=ProgressBar1.Position+1;
      procurar:=true;
      seek(APokemon,0);
      nome:='';
      coluna:=5;
      while texto[coluna]<>' ' do begin
        nome:=nome+texto[coluna];
        coluna:=coluna+1;
      end;
      repeat
        read(APokemon,Pokemon);
      until(Pokemon.nome=nome);
      seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70))
    end;

    if texto[2]='H' then procurar:=false;

    if procurar then begin
      nome_golpe:=copy(texto,34,12);
      if (nome_golpe<>'')then
        if (nome_golpe[1]<>' ') then begin
          seek(agolpe,0);
          repeat
            read(Agolpe,golpe);
            golpe2:=golpe.nome+'            ';
            setlength(golpe2,length(nome_golpe));
          until (Golpe2=nome_golpe);
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
          write(AGolpedoPokemon,GolpedoPokemon);
        end;
    end;
  end;

  for linha:=0 to Memo6.Lines.Capacity-1 do begin
    texto:=Memo6.Lines[linha]+' ';
    if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
      ProgressBar1.Position:=ProgressBar1.Position+1;
      procurar:=true;
      seek(APokemon,0);
      nome:='';
      coluna:=5;
      while texto[coluna]<>' ' do begin
        nome:=nome+texto[coluna];
        coluna:=coluna+1;
      end;
      repeat
        read(APokemon,Pokemon);
      until(Pokemon.nome=nome);
      seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70))
    end;

    if texto[2]='H' then procurar:=false;

    if procurar then begin
      nome_golpe:=copy(texto,34,12);
      if (nome_golpe<>'')then
        if (nome_golpe[1]<>' ') then begin
          seek(agolpe,0);
          repeat
            read(Agolpe,golpe);
            golpe2:=golpe.nome+'            ';
            setlength(golpe2,length(nome_golpe));
          until (Golpe2=nome_golpe);
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
          write(AGolpedoPokemon,GolpedoPokemon);
        end;
    end;
  end;

  for linha:=0 to Memo7.Lines.Capacity-1 do begin
    texto:=Memo7.Lines[linha]+' ';
    if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
      ProgressBar1.Position:=ProgressBar1.Position+1;
      procurar:=true;
      seek(APokemon,0);
      nome:='';
      coluna:=5;
      while texto[coluna]<>' ' do begin
        nome:=nome+texto[coluna];
        coluna:=coluna+1;
      end;
      repeat
        read(APokemon,Pokemon);
      until(Pokemon.nome=nome);
      seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70))
    end;

    if texto[2]='H' then procurar:=false;

    if procurar then begin
      nome_golpe:=copy(texto,34,12);
      if (nome_golpe<>'')then
        if (nome_golpe[1]<>' ') then begin
          seek(agolpe,0);
          repeat
            read(Agolpe,golpe);
            golpe2:=golpe.nome+'            ';
            setlength(golpe2,length(nome_golpe));
          until (Golpe2=nome_golpe);
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
          write(AGolpedoPokemon,GolpedoPokemon);
        end;
    end;
  end;

  for linha:=0 to Memo8.Lines.Capacity-1 do begin
    texto:=Memo8.Lines[linha]+' ';
    if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
      ProgressBar1.Position:=ProgressBar1.Position+1;
      procurar:=true;
      seek(APokemon,0);
      nome:='';
      coluna:=5;
      while texto[coluna]<>' ' do begin
        nome:=nome+texto[coluna];
        coluna:=coluna+1;
      end;
      repeat
        read(APokemon,Pokemon);
      until(Pokemon.nome=nome);
      seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70))
    end;

    if texto[2]='H' then procurar:=false;

    if procurar then begin
      nome_golpe:=copy(texto,34,12);
      if (nome_golpe<>'')then
        if (nome_golpe[1]<>' ') then begin
          seek(agolpe,0);
          repeat
            read(Agolpe,golpe);
            golpe2:=golpe.nome+'            ';
            setlength(golpe2,length(nome_golpe));
          until (Golpe2=nome_golpe);
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
          write(AGolpedoPokemon,GolpedoPokemon);
        end;
    end;
  end;

  for linha:=0 to memo1.Lines.Capacity-1 do begin
    texto:=memo1.Lines[linha]+' ';
    if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
      ProgressBar1.Position:=ProgressBar1.Position+1;
      procurar:=true;
      seek(APokemon,0);
      nome:='';
      coluna:=5;
      while texto[coluna]<>' ' do begin
        nome:=nome+texto[coluna];
        coluna:=coluna+1;
      end;
      repeat
        read(APokemon,Pokemon);
      until(Pokemon.nome=nome);
      seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70));
      repeat
        read(AGolpedoPokemon,GolpedoPokemon)
      until(GolpedoPokemon.golpe=400);
      seek(AGolpedoPokemon,filepos(AGolpedoPokemon)-1);
      texto:=memo1.Lines[linha-1];
      if texto<>'' then begin
        nome_golpe:=copy(texto,58,12);
        texto:=copy(texto,54,2);
        if(texto[1]=' ')then texto:=copy(texto,2,1);
        GolpedoPokemon.nivel:=strtoint(texto);
        seek(agolpe,0);
        repeat
          read(Agolpe,golpe);
          golpe2:=golpe.nome+'            ';
          setlength(golpe2,length(nome_golpe));
        until (Golpe2=nome_golpe);
        GolpedoPokemon.golpe:=filepos(AGolpe)-1;
        write(AGolpedoPokemon,GolpedoPokemon);
      end;
    end;
    texto:=memo1.Lines[linha]+' ';

    if texto[2]='T' then procurar:=false;

    if procurar then begin
      nome_golpe:=copy(texto,58,12);
      if (nome_golpe<>'')then
        if (nome_golpe[1]<>' ') then begin
          seek(agolpe,0);
          repeat
            read(Agolpe,golpe);
            golpe2:=golpe.nome+'            ';
            setlength(golpe2,length(nome_golpe));
          until (Golpe2=nome_golpe);
          texto:=copy(texto,54,2);
          if(texto[1]=' ')then texto:=copy(texto,2,1);
          GolpedoPokemon.nivel:=strtoint(texto);
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
         write(AGolpedoPokemon,GolpedoPokemon);
        end;
    end;
  end;

  for linha:=0 to memo2.Lines.Capacity-1 do begin
    texto:=memo2.Lines[linha]+' ';
    if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
      ProgressBar1.Position:=ProgressBar1.Position+1;
      procurar:=true;
      seek(APokemon,0);
      nome:='';
      coluna:=5;
      while texto[coluna]<>' ' do begin
        nome:=nome+texto[coluna];
        coluna:=coluna+1;
      end;
      repeat
        read(APokemon,Pokemon);
      until(Pokemon.nome=nome);
      seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70));
      repeat
        read(AGolpedoPokemon,GolpedoPokemon)
      until(GolpedoPokemon.golpe=400);
      seek(AGolpedoPokemon,filepos(AGolpedoPokemon)-1);
      texto:=memo2.Lines[linha-1];
      if texto<>'' then begin
        nome_golpe:=copy(texto,58,12);
        texto:=copy(texto,54,2);
        if(texto[1]=' ')then texto:=copy(texto,2,1);
        GolpedoPokemon.nivel:=strtoint(texto);
        seek(agolpe,0);
        repeat
          read(Agolpe,golpe);
          golpe2:=golpe.nome+'            ';
          setlength(golpe2,length(nome_golpe));
        until (Golpe2=nome_golpe);
        GolpedoPokemon.golpe:=filepos(AGolpe)-1;
        write(AGolpedoPokemon,GolpedoPokemon);
      end;
    end;
    texto:=memo2.Lines[linha]+' ';

    if texto[2]='T' then procurar:=false;

    if procurar then begin
      nome_golpe:=copy(texto,58,12);
      if (nome_golpe<>'')then
        if (nome_golpe[1]<>' ') then begin
          seek(agolpe,0);
          repeat
            read(Agolpe,golpe);
            golpe2:=golpe.nome+'            ';
            setlength(golpe2,length(nome_golpe));
          until (Golpe2=nome_golpe);
          texto:=copy(texto,54,2);
          if(texto[1]=' ')then texto:=copy(texto,2,1);
          GolpedoPokemon.nivel:=strtoint(texto);
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
         write(AGolpedoPokemon,GolpedoPokemon);
        end;
    end;
  end;

  for linha:=0 to memo3.Lines.Capacity-1 do begin
    texto:=memo3.Lines[linha]+' ';
    if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
      ProgressBar1.Position:=ProgressBar1.Position+1;
      procurar:=true;
      seek(APokemon,0);
      nome:='';
      coluna:=5;
      while texto[coluna]<>' ' do begin
        nome:=nome+texto[coluna];
        coluna:=coluna+1;
      end;
      repeat
        read(APokemon,Pokemon);
      until(Pokemon.nome=nome);
      seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70));
      repeat
        read(AGolpedoPokemon,GolpedoPokemon)
      until(GolpedoPokemon.golpe=400);
      seek(AGolpedoPokemon,filepos(AGolpedoPokemon)-1);
      texto:=memo3.Lines[linha-1];
      if texto<>'' then begin
        nome_golpe:=copy(texto,58,12);
        texto:=copy(texto,54,2);
        if(texto[1]=' ')then texto:=copy(texto,2,1);
        GolpedoPokemon.nivel:=strtoint(texto);
        seek(agolpe,0);
        repeat
          read(Agolpe,golpe);
          golpe2:=golpe.nome+'            ';
          setlength(golpe2,length(nome_golpe));
        until (Golpe2=nome_golpe);
        GolpedoPokemon.golpe:=filepos(AGolpe)-1;
        write(AGolpedoPokemon,GolpedoPokemon);
      end;
    end;
    texto:=memo3.Lines[linha]+' ';

    if texto[2]='T' then procurar:=false;

    if procurar then begin
      nome_golpe:=copy(texto,58,12);
      if (nome_golpe<>'')then
        if (nome_golpe[1]<>' ') then begin
          seek(agolpe,0);
          repeat
            read(Agolpe,golpe);
            golpe2:=golpe.nome+'            ';
            setlength(golpe2,length(nome_golpe));
          until (Golpe2=nome_golpe);
          texto:=copy(texto,54,2);
          if(texto[1]=' ')then texto:=copy(texto,2,1);
          GolpedoPokemon.nivel:=strtoint(texto);
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
         write(AGolpedoPokemon,GolpedoPokemon);
        end;
    end;
  end;

  for linha:=0 to memo4.Lines.Capacity-1 do begin
    texto:=memo4.Lines[linha]+' ';
    if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
      ProgressBar1.Position:=ProgressBar1.Position+1;
      procurar:=true;
      seek(APokemon,0);
      nome:='';
      coluna:=5;
      while texto[coluna]<>' ' do begin
        nome:=nome+texto[coluna];
        coluna:=coluna+1;
      end;
      repeat
        read(APokemon,Pokemon);
      until(Pokemon.nome=nome);
      seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70));
      repeat
        read(AGolpedoPokemon,GolpedoPokemon)
      until(GolpedoPokemon.golpe=400);
      seek(AGolpedoPokemon,filepos(AGolpedoPokemon)-1);
      texto:=memo4.Lines[linha-1];
      if texto<>'' then begin
        nome_golpe:=copy(texto,58,12);
        texto:=copy(texto,54,2);
        if(texto[1]=' ')then texto:=copy(texto,2,1);
        GolpedoPokemon.nivel:=strtoint(texto);
        seek(agolpe,0);
        repeat
          read(Agolpe,golpe);
          golpe2:=golpe.nome+'            ';
          setlength(golpe2,length(nome_golpe));
        until (Golpe2=nome_golpe);
        GolpedoPokemon.golpe:=filepos(AGolpe)-1;
        write(AGolpedoPokemon,GolpedoPokemon);
      end;
    end;
    texto:=memo4.Lines[linha]+' ';

    if texto[2]='T' then procurar:=false;

    if procurar then begin
      nome_golpe:=copy(texto,58,12);
      if (nome_golpe<>'')then
        if (nome_golpe[1]<>' ') then begin
          seek(agolpe,0);
          repeat
            read(Agolpe,golpe);
            golpe2:=golpe.nome+'            ';
            setlength(golpe2,length(nome_golpe));
          until (Golpe2=nome_golpe);
          texto:=copy(texto,54,2);
          if(texto[1]=' ')then texto:=copy(texto,2,1);
          GolpedoPokemon.nivel:=strtoint(texto);
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
         write(AGolpedoPokemon,GolpedoPokemon);
        end;
    end;
  end;

  for linha:=0 to memo5.Lines.Capacity-1 do begin
    texto:=memo5.Lines[linha]+' ';
    if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
      ProgressBar1.Position:=ProgressBar1.Position+1;
      procurar:=true;
      seek(APokemon,0);
      nome:='';
      coluna:=5;
      while texto[coluna]<>' ' do begin
        nome:=nome+texto[coluna];
        coluna:=coluna+1;
      end;
      repeat
        read(APokemon,Pokemon);
      until(Pokemon.nome=nome);
      seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70));
      repeat
        read(AGolpedoPokemon,GolpedoPokemon)
      until(GolpedoPokemon.golpe=400);
      seek(AGolpedoPokemon,filepos(AGolpedoPokemon)-1);
      texto:=memo5.Lines[linha-1];
      if texto<>'' then begin
        nome_golpe:=copy(texto,58,12);
        texto:=copy(texto,54,2);
        if(texto[1]=' ')then texto:=copy(texto,2,1);
        GolpedoPokemon.nivel:=strtoint(texto);
        seek(agolpe,0);
        repeat
          read(Agolpe,golpe);
          golpe2:=golpe.nome+'            ';
          setlength(golpe2,length(nome_golpe));
        until (Golpe2=nome_golpe);
        GolpedoPokemon.golpe:=filepos(AGolpe)-1;
        write(AGolpedoPokemon,GolpedoPokemon);
      end;
    end;
    texto:=memo5.Lines[linha]+' ';

    if texto[2]='T' then procurar:=false;

    if procurar then begin
      nome_golpe:=copy(texto,58,12);
      if (nome_golpe<>'')then
        if (nome_golpe[1]<>' ') then begin
          seek(agolpe,0);
          repeat
            read(Agolpe,golpe);
            golpe2:=golpe.nome+'            ';
            setlength(golpe2,length(nome_golpe));
          until (Golpe2=nome_golpe);
          texto:=copy(texto,54,2);
          if(texto[1]=' ')then texto:=copy(texto,2,1);
          GolpedoPokemon.nivel:=strtoint(texto);
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
         write(AGolpedoPokemon,GolpedoPokemon);
        end;
    end;
  end;

  for linha:=0 to memo6.Lines.Capacity-1 do begin
    texto:=memo6.Lines[linha]+' ';
    if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
      ProgressBar1.Position:=ProgressBar1.Position+1;
      procurar:=true;
      seek(APokemon,0);
      nome:='';
      coluna:=5;
      while texto[coluna]<>' ' do begin
        nome:=nome+texto[coluna];
        coluna:=coluna+1;
      end;
      repeat
        read(APokemon,Pokemon);
      until(Pokemon.nome=nome);
      seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70));
      repeat
        read(AGolpedoPokemon,GolpedoPokemon)
      until(GolpedoPokemon.golpe=400);
      seek(AGolpedoPokemon,filepos(AGolpedoPokemon)-1);
      texto:=memo6.Lines[linha-1];
      if texto<>'' then begin
        nome_golpe:=copy(texto,58,12);
        texto:=copy(texto,54,2);
        if(texto[1]=' ')then texto:=copy(texto,2,1);
        GolpedoPokemon.nivel:=strtoint(texto);
        seek(agolpe,0);
        repeat
          read(Agolpe,golpe);
          golpe2:=golpe.nome+'            ';
          setlength(golpe2,length(nome_golpe));
        until (Golpe2=nome_golpe);
        GolpedoPokemon.golpe:=filepos(AGolpe)-1;
        write(AGolpedoPokemon,GolpedoPokemon);
      end;
    end;
    texto:=memo6.Lines[linha]+' ';

    if texto[2]='T' then procurar:=false;

    if procurar then begin
      nome_golpe:=copy(texto,58,12);
      if (nome_golpe<>'')then
        if (nome_golpe[1]<>' ') then begin
          seek(agolpe,0);
          repeat
            read(Agolpe,golpe);
            golpe2:=golpe.nome+'            ';
            setlength(golpe2,length(nome_golpe));
          until (Golpe2=nome_golpe);
          texto:=copy(texto,54,2);
          if(texto[1]=' ')then texto:=copy(texto,2,1);
          GolpedoPokemon.nivel:=strtoint(texto);
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
         write(AGolpedoPokemon,GolpedoPokemon);
        end;
    end;
  end;

  for linha:=0 to memo7.Lines.Capacity-1 do begin
    texto:=memo7.Lines[linha]+' ';
    if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
      ProgressBar1.Position:=ProgressBar1.Position+1;
      procurar:=true;
      seek(APokemon,0);
      nome:='';
      coluna:=5;
      while texto[coluna]<>' ' do begin
        nome:=nome+texto[coluna];
        coluna:=coluna+1;
      end;
      repeat
        read(APokemon,Pokemon);
      until(Pokemon.nome=nome);
      seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70));
      repeat
        read(AGolpedoPokemon,GolpedoPokemon)
      until(GolpedoPokemon.golpe=400);
      seek(AGolpedoPokemon,filepos(AGolpedoPokemon)-1);
      texto:=memo7.Lines[linha-1];
      if texto<>'' then begin
        nome_golpe:=copy(texto,58,12);
        texto:=copy(texto,54,2);
        if(texto[1]=' ')then texto:=copy(texto,2,1);
        GolpedoPokemon.nivel:=strtoint(texto);
        seek(agolpe,0);
        repeat
          read(Agolpe,golpe);
          golpe2:=golpe.nome+'            ';
          setlength(golpe2,length(nome_golpe));
        until (Golpe2=nome_golpe);
        GolpedoPokemon.golpe:=filepos(AGolpe)-1;
        write(AGolpedoPokemon,GolpedoPokemon);
      end;
    end;
    texto:=memo7.Lines[linha]+' ';

    if texto[2]='T' then procurar:=false;

    if procurar then begin
      nome_golpe:=copy(texto,58,12);
      if (nome_golpe<>'')then
        if (nome_golpe[1]<>' ') then begin
          seek(agolpe,0);
          repeat
            read(Agolpe,golpe);
            golpe2:=golpe.nome+'            ';
            setlength(golpe2,length(nome_golpe));
          until (Golpe2=nome_golpe);
          texto:=copy(texto,54,2);
          if(texto[1]=' ')then texto:=copy(texto,2,1);
          GolpedoPokemon.nivel:=strtoint(texto);
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
         write(AGolpedoPokemon,GolpedoPokemon);
        end;
    end;
  end;

  for linha:=0 to memo8.Lines.Capacity-1 do begin
    texto:=memo8.Lines[linha]+' ';
    if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
      ProgressBar1.Position:=ProgressBar1.Position+1;
      procurar:=true;
      seek(APokemon,0);
      nome:='';
      coluna:=5;
      while texto[coluna]<>' ' do begin
        nome:=nome+texto[coluna];
        coluna:=coluna+1;
      end;
      repeat
        read(APokemon,Pokemon);
      until(Pokemon.nome=nome);
      seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70));
      repeat
        read(AGolpedoPokemon,GolpedoPokemon)
      until(GolpedoPokemon.golpe=400);
      seek(AGolpedoPokemon,filepos(AGolpedoPokemon)-1);
      texto:=memo8.Lines[linha-1];
      if texto<>'' then begin
        nome_golpe:=copy(texto,58,12);
        texto:=copy(texto,54,2);
        if(texto[1]=' ')then texto:=copy(texto,2,1);
        GolpedoPokemon.nivel:=strtoint(texto);
        seek(agolpe,0);
        repeat
          read(Agolpe,golpe);
          golpe2:=golpe.nome+'            ';
          setlength(golpe2,length(nome_golpe));
        until (Golpe2=nome_golpe);
        GolpedoPokemon.golpe:=filepos(AGolpe)-1;
        write(AGolpedoPokemon,GolpedoPokemon);
      end;
    end;
    texto:=memo8.Lines[linha]+' ';

    if texto[2]='T' then procurar:=false;

    if procurar then begin
      nome_golpe:=copy(texto,58,12);
      if (nome_golpe<>'')then
        if (nome_golpe[1]<>' ') then begin
          seek(agolpe,0);
          repeat
            read(Agolpe,golpe);
            golpe2:=golpe.nome+'            ';
            setlength(golpe2,length(nome_golpe));
          until (Golpe2=nome_golpe);
          texto:=copy(texto,54,2);
          if(texto[1]=' ')then texto:=copy(texto,2,1);
          GolpedoPokemon.nivel:=strtoint(texto);
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
         write(AGolpedoPokemon,GolpedoPokemon);
        end;
    end;
  end;

  procurar:=false;
  nome_golpe:='';
  for linha:=0 to memo1.Lines.Capacity-1 do begin
    texto:=memo1.Lines[linha];
    if texto='' then  procurar:=false
    else begin
      if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
        ProgressBar1.Position:=ProgressBar1.Position+1;
        procurar:=false;
        seek(APokemon,0);
        nome:='';
        coluna:=5;
        while (texto[coluna]<>' ')and(texto[coluna]<>'') do begin
          nome:=nome+texto[coluna];
          coluna:=coluna+1;
        end;
        repeat
          read(APokemon,Pokemon);
        until(Pokemon.nome=nome);
        seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70));
        repeat
          read(AGolpedoPokemon,GolpedoPokemon);
        until(GolpedoPokemon.golpe=400);
        seek(AGolpedoPokemon,filepos(AGolpedoPokemon)-1);
      end;

      if texto[2]='T' then procurar:=true;
      if texto[2]='B' then procurar:=false;

      if procurar then begin
        GolpedoPokemon.nivel:=0;
        coluna:=8;
        repeat
          coluna:=coluna+1;
          if texto[coluna]=',' then begin
            seek(AGolpe,0);
            repeat
              read(AGolpe,Golpe);
            until golpe.nome=nome_golpe;
            GolpedoPokemon.golpe:=filepos(AGolpe)-1;
            virgula:=true;
            write(AGolpedoPokemon,GolpedoPokemon);
          end
          else if texto[coluna]=' ' then begin
          if virgula then nome_golpe:=''
          else nome_golpe:=nome_golpe+' ';
          virgula:=false;
          end
          else nome_golpe:=nome_golpe+texto[coluna];
        until(coluna=length(texto));
        if not virgula then begin
          seek(AGolpe,0);
          repeat
            read(AGolpe,Golpe);
          until golpe.nome=nome_golpe;
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
          write(AGolpedoPokemon,GolpedoPokemon);
        end;
        nome_golpe:=''
      end;
    end;
  end;


  procurar:=false;
  nome_golpe:='';
  for linha:=0 to memo2.Lines.Capacity-1 do begin
    texto:=memo2.Lines[linha];
    if texto='' then  procurar:=false
    else begin
      if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
        ProgressBar1.Position:=ProgressBar1.Position+1;
        procurar:=false;
        seek(APokemon,0);
        nome:='';
        coluna:=5;
        while (texto[coluna]<>' ')and(texto[coluna]<>'') do begin
          nome:=nome+texto[coluna];
          coluna:=coluna+1;
        end;
        repeat
          read(APokemon,Pokemon);
        until(Pokemon.nome=nome);
        seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70));
        repeat
          read(AGolpedoPokemon,GolpedoPokemon);
        until(GolpedoPokemon.golpe=400);
        seek(AGolpedoPokemon,filepos(AGolpedoPokemon)-1);
      end;

      if texto[2]='T' then procurar:=true;
      if texto[2]='B' then procurar:=false;

      if procurar then begin
        GolpedoPokemon.nivel:=0;
        coluna:=8;
        repeat
          coluna:=coluna+1;
          if texto[coluna]=',' then begin
            seek(AGolpe,0);
            repeat
              read(AGolpe,Golpe);
            until golpe.nome=nome_golpe;
            GolpedoPokemon.golpe:=filepos(AGolpe)-1;
            virgula:=true;
            write(AGolpedoPokemon,GolpedoPokemon);
          end
          else if texto[coluna]=' ' then begin
          if virgula then nome_golpe:=''
          else nome_golpe:=nome_golpe+' ';
          virgula:=false;
          end
          else nome_golpe:=nome_golpe+texto[coluna];
        until(coluna=length(texto));
        if not virgula then begin
          seek(AGolpe,0);
          repeat
            read(AGolpe,Golpe);
          until golpe.nome=nome_golpe;
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
          write(AGolpedoPokemon,GolpedoPokemon);
        end;
        nome_golpe:=''
      end;
    end;
  end;


  procurar:=false;
  nome_golpe:='';
  for linha:=0 to memo3.Lines.Capacity-1 do begin
    texto:=memo3.Lines[linha];
    if texto='' then  procurar:=false
    else begin
      if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
        ProgressBar1.Position:=ProgressBar1.Position+1;
        procurar:=false;
        seek(APokemon,0);
        nome:='';
        coluna:=5;
        while (texto[coluna]<>' ')and(texto[coluna]<>'') do begin
          nome:=nome+texto[coluna];
          coluna:=coluna+1;
        end;
        repeat
          read(APokemon,Pokemon);
        until(Pokemon.nome=nome);
        seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70));
        repeat
          read(AGolpedoPokemon,GolpedoPokemon);
        until(GolpedoPokemon.golpe=400);
        seek(AGolpedoPokemon,filepos(AGolpedoPokemon)-1);
      end;

      if texto[2]='T' then procurar:=true;
      if texto[2]='B' then procurar:=false;

      if procurar then begin
        GolpedoPokemon.nivel:=0;
        coluna:=8;
        repeat
          coluna:=coluna+1;
          if texto[coluna]=',' then begin
            seek(AGolpe,0);
            repeat
              read(AGolpe,Golpe);
            until golpe.nome=nome_golpe;
            GolpedoPokemon.golpe:=filepos(AGolpe)-1;
            virgula:=true;
            write(AGolpedoPokemon,GolpedoPokemon);
          end
          else if texto[coluna]=' ' then begin
          if virgula then nome_golpe:=''
          else nome_golpe:=nome_golpe+' ';
          virgula:=false;
          end
          else nome_golpe:=nome_golpe+texto[coluna];
        until(coluna=length(texto));
        if not virgula then begin
          seek(AGolpe,0);
          repeat
            read(AGolpe,Golpe);
          until golpe.nome=nome_golpe;
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
          write(AGolpedoPokemon,GolpedoPokemon);
        end;
        nome_golpe:=''
      end;
    end;
  end;


  procurar:=false;
  nome_golpe:='';
  for linha:=0 to memo4.Lines.Capacity-1 do begin
    texto:=memo4.Lines[linha];
    if texto='' then  procurar:=false
    else begin
      if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
        ProgressBar1.Position:=ProgressBar1.Position+1;
        procurar:=false;
        seek(APokemon,0);
        nome:='';
        coluna:=5;
        while (texto[coluna]<>' ')and(texto[coluna]<>'') do begin
          nome:=nome+texto[coluna];
          coluna:=coluna+1;
        end;
        repeat
          read(APokemon,Pokemon);
        until(Pokemon.nome=nome);
        seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70));
        repeat
          read(AGolpedoPokemon,GolpedoPokemon);
        until(GolpedoPokemon.golpe=400);
        seek(AGolpedoPokemon,filepos(AGolpedoPokemon)-1);
      end;

      if texto[2]='T' then procurar:=true;
      if texto[2]='B' then procurar:=false;

      if procurar then begin
        GolpedoPokemon.nivel:=0;
        coluna:=8;
        repeat
          coluna:=coluna+1;
          if texto[coluna]=',' then begin
            seek(AGolpe,0);
            repeat
              read(AGolpe,Golpe);
            until golpe.nome=nome_golpe;
            GolpedoPokemon.golpe:=filepos(AGolpe)-1;
            virgula:=true;
            write(AGolpedoPokemon,GolpedoPokemon);
          end
          else if texto[coluna]=' ' then begin
          if virgula then nome_golpe:=''
          else nome_golpe:=nome_golpe+' ';
          virgula:=false;
          end
          else nome_golpe:=nome_golpe+texto[coluna];
        until(coluna=length(texto));
        if not virgula then begin
          seek(AGolpe,0);
          repeat
            read(AGolpe,Golpe);
          until golpe.nome=nome_golpe;
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
          write(AGolpedoPokemon,GolpedoPokemon);
        end;
        nome_golpe:=''
      end;
    end;
  end;


  procurar:=false;
  nome_golpe:='';
  for linha:=0 to memo5.Lines.Capacity-1 do begin
    texto:=memo5.Lines[linha];
    if texto='' then  procurar:=false
    else begin
      if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
        ProgressBar1.Position:=ProgressBar1.Position+1;
        procurar:=false;
        seek(APokemon,0);
        nome:='';
        coluna:=5;
        while (texto[coluna]<>' ')and(texto[coluna]<>'') do begin
          nome:=nome+texto[coluna];
          coluna:=coluna+1;
        end;
        repeat
          read(APokemon,Pokemon);
        until(Pokemon.nome=nome);
        seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70));
        repeat
          read(AGolpedoPokemon,GolpedoPokemon);
        until(GolpedoPokemon.golpe=400);
        seek(AGolpedoPokemon,filepos(AGolpedoPokemon)-1);
      end;

      if texto[2]='T' then procurar:=true;
      if texto[2]='B' then procurar:=false;

      if procurar then begin
        GolpedoPokemon.nivel:=0;
        coluna:=8;
        repeat
          coluna:=coluna+1;
          if texto[coluna]=',' then begin
            seek(AGolpe,0);
            repeat
              read(AGolpe,Golpe);
            until golpe.nome=nome_golpe;
            GolpedoPokemon.golpe:=filepos(AGolpe)-1;
            virgula:=true;
            write(AGolpedoPokemon,GolpedoPokemon);
          end
          else if texto[coluna]=' ' then begin
          if virgula then nome_golpe:=''
          else nome_golpe:=nome_golpe+' ';
          virgula:=false;
          end
          else nome_golpe:=nome_golpe+texto[coluna];
        until(coluna=length(texto));
        if not virgula then begin
          seek(AGolpe,0);
          repeat
            read(AGolpe,Golpe);
          until golpe.nome=nome_golpe;
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
          write(AGolpedoPokemon,GolpedoPokemon);
        end;
        nome_golpe:=''
      end;
    end;
  end;


  procurar:=false;
  nome_golpe:='';
  for linha:=0 to memo6.Lines.Capacity-1 do begin
    texto:=memo6.Lines[linha];
    if texto='' then  procurar:=false
    else begin
      if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
        ProgressBar1.Position:=ProgressBar1.Position+1;
        procurar:=false;
        seek(APokemon,0);
        nome:='';
        coluna:=5;
        while (texto[coluna]<>' ')and(texto[coluna]<>'') do begin
          nome:=nome+texto[coluna];
          coluna:=coluna+1;
        end;
        repeat
          read(APokemon,Pokemon);
        until(Pokemon.nome=nome);
        seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70));
        repeat
          read(AGolpedoPokemon,GolpedoPokemon);
        until(GolpedoPokemon.golpe=400);
        seek(AGolpedoPokemon,filepos(AGolpedoPokemon)-1);
      end;

      if texto[2]='T' then procurar:=true;
      if texto[2]='B' then procurar:=false;

      if procurar then begin
        GolpedoPokemon.nivel:=0;
        coluna:=8;
        repeat
          coluna:=coluna+1;
          if texto[coluna]=',' then begin
            seek(AGolpe,0);
            repeat
              read(AGolpe,Golpe);
            until golpe.nome=nome_golpe;
            GolpedoPokemon.golpe:=filepos(AGolpe)-1;
            virgula:=true;
            write(AGolpedoPokemon,GolpedoPokemon);
          end
          else if texto[coluna]=' ' then begin
          if virgula then nome_golpe:=''
          else nome_golpe:=nome_golpe+' ';
          virgula:=false;
          end
          else nome_golpe:=nome_golpe+texto[coluna];
        until(coluna=length(texto));
        if not virgula then begin
          seek(AGolpe,0);
          repeat
            read(AGolpe,Golpe);
          until golpe.nome=nome_golpe;
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
          write(AGolpedoPokemon,GolpedoPokemon);
        end;
        nome_golpe:=''
      end;
    end;
  end;


  procurar:=false;
  nome_golpe:='';
  for linha:=0 to memo7.Lines.Capacity-1 do begin
    texto:=memo7.Lines[linha];
    if texto='' then  procurar:=false
    else begin
      if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
        ProgressBar1.Position:=ProgressBar1.Position+1;
        procurar:=false;
        seek(APokemon,0);
        nome:='';
        coluna:=5;
        while (texto[coluna]<>' ')and(texto[coluna]<>'') do begin
          nome:=nome+texto[coluna];
          coluna:=coluna+1;
        end;
        repeat
          read(APokemon,Pokemon);
        until(Pokemon.nome=nome);
        seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70));
        repeat
          read(AGolpedoPokemon,GolpedoPokemon);
        until(GolpedoPokemon.golpe=400);
        seek(AGolpedoPokemon,filepos(AGolpedoPokemon)-1);
      end;

      if texto[2]='T' then procurar:=true;
      if texto[2]='B' then procurar:=false;

      if procurar then begin
        GolpedoPokemon.nivel:=0;
        coluna:=8;
        repeat
          coluna:=coluna+1;
          if texto[coluna]=',' then begin
            seek(AGolpe,0);
            repeat
              read(AGolpe,Golpe);
            until golpe.nome=nome_golpe;
            GolpedoPokemon.golpe:=filepos(AGolpe)-1;
            virgula:=true;
            write(AGolpedoPokemon,GolpedoPokemon);
          end
          else if texto[coluna]=' ' then begin
          if virgula then nome_golpe:=''
          else nome_golpe:=nome_golpe+' ';
          virgula:=false;
          end
          else nome_golpe:=nome_golpe+texto[coluna];
        until(coluna=length(texto));
        if not virgula then begin
          seek(AGolpe,0);
          repeat
            read(AGolpe,Golpe);
          until golpe.nome=nome_golpe;
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
          write(AGolpedoPokemon,GolpedoPokemon);
        end;
        nome_golpe:=''
      end;
    end;
  end;


  procurar:=false;
  nome_golpe:='';
  for linha:=0 to memo8.Lines.Capacity-1 do begin
    texto:=memo8.Lines[linha];
    if texto='' then  procurar:=false
    else begin
      if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
        ProgressBar1.Position:=ProgressBar1.Position+1;
        procurar:=false;
        seek(APokemon,0);
        nome:='';
        coluna:=5;
        while (texto[coluna]<>' ')and(texto[coluna]<>'') do begin
          nome:=nome+texto[coluna];
          coluna:=coluna+1;
        end;
        repeat
          read(APokemon,Pokemon);
        until(Pokemon.nome=nome);
        seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70));
        repeat
          read(AGolpedoPokemon,GolpedoPokemon);
        until(GolpedoPokemon.golpe=400);
        seek(AGolpedoPokemon,filepos(AGolpedoPokemon)-1);
      end;

      if texto[2]='T' then procurar:=true;
      if texto[2]='B' then procurar:=false;

      if procurar then begin
        GolpedoPokemon.nivel:=0;
        coluna:=8;
        repeat
          coluna:=coluna+1;
          if texto[coluna]=',' then begin
            seek(AGolpe,0);
            repeat
              read(AGolpe,Golpe);
            until golpe.nome=nome_golpe;
            GolpedoPokemon.golpe:=filepos(AGolpe)-1;
            virgula:=true;
            write(AGolpedoPokemon,GolpedoPokemon);
          end
          else if texto[coluna]=' ' then begin
          if virgula then nome_golpe:=''
          else nome_golpe:=nome_golpe+' ';
          virgula:=false;
          end
          else nome_golpe:=nome_golpe+texto[coluna];
        until(coluna=length(texto));
        if not virgula then begin
          seek(AGolpe,0);
          repeat
            read(AGolpe,Golpe);
          until golpe.nome=nome_golpe;
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
          write(AGolpedoPokemon,GolpedoPokemon);
        end;
        nome_golpe:=''
      end;
    end;
  end;


  procurar:=false;
  nome_golpe:='';
  for linha:=0 to memo1.Lines.Capacity-1 do begin
    texto:=memo1.Lines[linha];
    if texto='' then  procurar:=false
    else begin
      if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
        ProgressBar1.Position:=ProgressBar1.Position+1;
        procurar:=false;
        seek(APokemon,0);
        nome:='';
        coluna:=5;
        while (texto[coluna]<>' ')and(texto[coluna]<>'') do begin
          nome:=nome+texto[coluna];
          coluna:=coluna+1;
        end;
        repeat
          read(APokemon,Pokemon);
        until(Pokemon.nome=nome);
        seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70));
        repeat
          read(AGolpedoPokemon,GolpedoPokemon);
        until(GolpedoPokemon.golpe=400);
        seek(AGolpedoPokemon,filepos(AGolpedoPokemon)-1);
      end;

      if texto[2]='B' then procurar:=true;

      if procurar then begin
        GolpedoPokemon.nivel:=1;
        coluna:=8;
        repeat
          coluna:=coluna+1;
          if texto[coluna]=',' then begin
            seek(AGolpe,0);
            repeat
              read(AGolpe,Golpe);
            until golpe.nome=nome_golpe;
            GolpedoPokemon.golpe:=filepos(AGolpe)-1;
            virgula:=true;
            write(AGolpedoPokemon,GolpedoPokemon);
          end
          else if texto[coluna]=' ' then begin
          if virgula then nome_golpe:=''
          else nome_golpe:=nome_golpe+' ';
          virgula:=false;
          end
          else nome_golpe:=nome_golpe+texto[coluna];
        until(coluna=length(texto));
        if not virgula then begin
          seek(AGolpe,0);
          repeat
            read(AGolpe,Golpe);
          until golpe.nome=nome_golpe;
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
          write(AGolpedoPokemon,GolpedoPokemon);
        end;
        nome_golpe:=''
      end;
    end;
  end;


  procurar:=false;
  nome_golpe:='';
  for linha:=0 to memo2.Lines.Capacity-1 do begin
    texto:=memo2.Lines[linha];
    if texto='' then  procurar:=false
    else begin
      if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
        ProgressBar1.Position:=ProgressBar1.Position+1;
        procurar:=false;
        seek(APokemon,0);
        nome:='';
        coluna:=5;
        while (texto[coluna]<>' ')and(texto[coluna]<>'') do begin
          nome:=nome+texto[coluna];
          coluna:=coluna+1;
        end;
        repeat
          read(APokemon,Pokemon);
        until(Pokemon.nome=nome);
        seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70));
        repeat
          read(AGolpedoPokemon,GolpedoPokemon);
        until(GolpedoPokemon.golpe=400);
        seek(AGolpedoPokemon,filepos(AGolpedoPokemon)-1);
      end;

      if texto[2]='B' then procurar:=true;

      if procurar then begin
        GolpedoPokemon.nivel:=1;
        coluna:=8;
        repeat
          coluna:=coluna+1;
          if texto[coluna]=',' then begin
            seek(AGolpe,0);
            repeat
              read(AGolpe,Golpe);
            until golpe.nome=nome_golpe;
            GolpedoPokemon.golpe:=filepos(AGolpe)-1;
            virgula:=true;
            write(AGolpedoPokemon,GolpedoPokemon);
          end
          else if texto[coluna]=' ' then begin
          if virgula then nome_golpe:=''
          else nome_golpe:=nome_golpe+' ';
          virgula:=false;
          end
          else nome_golpe:=nome_golpe+texto[coluna];
        until(coluna=length(texto));
        if not virgula then begin
          seek(AGolpe,0);
          repeat
            read(AGolpe,Golpe);
          until golpe.nome=nome_golpe;
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
          write(AGolpedoPokemon,GolpedoPokemon);
        end;
        nome_golpe:=''
      end;
    end;
  end;


  procurar:=false;
  nome_golpe:='';
  for linha:=0 to memo3.Lines.Capacity-1 do begin
    texto:=memo3.Lines[linha];
    if texto='' then  procurar:=false
    else begin
      if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
        ProgressBar1.Position:=ProgressBar1.Position+1;
        procurar:=false;
        seek(APokemon,0);
        nome:='';
        coluna:=5;
        while (texto[coluna]<>' ')and(texto[coluna]<>'') do begin
          nome:=nome+texto[coluna];
          coluna:=coluna+1;
        end;
        repeat
          read(APokemon,Pokemon);
        until(Pokemon.nome=nome);
        seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70));
        repeat
          read(AGolpedoPokemon,GolpedoPokemon);
        until(GolpedoPokemon.golpe=400);
        seek(AGolpedoPokemon,filepos(AGolpedoPokemon)-1);
      end;

      if texto[2]='B' then procurar:=true;

      if procurar then begin
        GolpedoPokemon.nivel:=1;
        coluna:=8;
        repeat
          coluna:=coluna+1;
          if texto[coluna]=',' then begin
            seek(AGolpe,0);
            repeat
              read(AGolpe,Golpe);
            until golpe.nome=nome_golpe;
            GolpedoPokemon.golpe:=filepos(AGolpe)-1;
            virgula:=true;
            write(AGolpedoPokemon,GolpedoPokemon);
          end
          else if texto[coluna]=' ' then begin
          if virgula then nome_golpe:=''
          else nome_golpe:=nome_golpe+' ';
          virgula:=false;
          end
          else nome_golpe:=nome_golpe+texto[coluna];
        until(coluna=length(texto));
        if not virgula then begin
          seek(AGolpe,0);
          repeat
            read(AGolpe,Golpe);
          until golpe.nome=nome_golpe;
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
          write(AGolpedoPokemon,GolpedoPokemon);
        end;
        nome_golpe:=''
      end;
    end;
  end;


  procurar:=false;
  nome_golpe:='';
  for linha:=0 to memo4.Lines.Capacity-1 do begin
    texto:=memo4.Lines[linha];
    if texto='' then  procurar:=false
    else begin
      if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
        ProgressBar1.Position:=ProgressBar1.Position+1;
        procurar:=false;
        seek(APokemon,0);
        nome:='';
        coluna:=5;
        while (texto[coluna]<>' ')and(texto[coluna]<>'') do begin
          nome:=nome+texto[coluna];
          coluna:=coluna+1;
        end;
        repeat
          read(APokemon,Pokemon);
        until(Pokemon.nome=nome);
        seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70));
        repeat
          read(AGolpedoPokemon,GolpedoPokemon);
        until(GolpedoPokemon.golpe=400);
        seek(AGolpedoPokemon,filepos(AGolpedoPokemon)-1);
      end;

      if texto[2]='B' then procurar:=true;

      if procurar then begin
        GolpedoPokemon.nivel:=1;
        coluna:=8;
        repeat
          coluna:=coluna+1;
          if texto[coluna]=',' then begin
            seek(AGolpe,0);
            repeat
              read(AGolpe,Golpe);
            until golpe.nome=nome_golpe;
            GolpedoPokemon.golpe:=filepos(AGolpe)-1;
            virgula:=true;
            write(AGolpedoPokemon,GolpedoPokemon);
          end
          else if texto[coluna]=' ' then begin
          if virgula then nome_golpe:=''
          else nome_golpe:=nome_golpe+' ';
          virgula:=false;
          end
          else nome_golpe:=nome_golpe+texto[coluna];
        until(coluna=length(texto));
        if not virgula then begin
          seek(AGolpe,0);
          repeat
            read(AGolpe,Golpe);
          until golpe.nome=nome_golpe;
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
          write(AGolpedoPokemon,GolpedoPokemon);
        end;
        nome_golpe:=''
      end;
    end;
  end;


  procurar:=false;
  nome_golpe:='';
  for linha:=0 to memo5.Lines.Capacity-1 do begin
    texto:=memo5.Lines[linha];
    if texto='' then  procurar:=false
    else begin
      if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
        ProgressBar1.Position:=ProgressBar1.Position+1;
        procurar:=false;
        seek(APokemon,0);
        nome:='';
        coluna:=5;
        while (texto[coluna]<>' ')and(texto[coluna]<>'') do begin
          nome:=nome+texto[coluna];
          coluna:=coluna+1;
        end;
        repeat
          read(APokemon,Pokemon);
        until(Pokemon.nome=nome);
        seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70));
        repeat
          read(AGolpedoPokemon,GolpedoPokemon);
        until(GolpedoPokemon.golpe=400);
        seek(AGolpedoPokemon,filepos(AGolpedoPokemon)-1);
      end;

      if texto[2]='B' then procurar:=true;

      if procurar then begin
        GolpedoPokemon.nivel:=1;
        coluna:=8;
        repeat
          coluna:=coluna+1;
          if texto[coluna]=',' then begin
            seek(AGolpe,0);
            repeat
              read(AGolpe,Golpe);
            until golpe.nome=nome_golpe;
            GolpedoPokemon.golpe:=filepos(AGolpe)-1;
            virgula:=true;
            write(AGolpedoPokemon,GolpedoPokemon);
          end
          else if texto[coluna]=' ' then begin
          if virgula then nome_golpe:=''
          else nome_golpe:=nome_golpe+' ';
          virgula:=false;
          end
          else nome_golpe:=nome_golpe+texto[coluna];
        until(coluna=length(texto));
        if not virgula then begin
          seek(AGolpe,0);
          repeat
            read(AGolpe,Golpe);
          until golpe.nome=nome_golpe;
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
          write(AGolpedoPokemon,GolpedoPokemon);
        end;
        nome_golpe:=''
      end;
    end;
  end;


  procurar:=false;
  nome_golpe:='';
  for linha:=0 to memo6.Lines.Capacity-1 do begin
    texto:=memo6.Lines[linha];
    if texto='' then  procurar:=false
    else begin
      if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
        ProgressBar1.Position:=ProgressBar1.Position+1;
        procurar:=false;
        seek(APokemon,0);
        nome:='';
        coluna:=5;
        while (texto[coluna]<>' ')and(texto[coluna]<>'') do begin
          nome:=nome+texto[coluna];
          coluna:=coluna+1;
        end;
        repeat
          read(APokemon,Pokemon);
        until(Pokemon.nome=nome);
        seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70));
        repeat
          read(AGolpedoPokemon,GolpedoPokemon);
        until(GolpedoPokemon.golpe=400);
        seek(AGolpedoPokemon,filepos(AGolpedoPokemon)-1);
      end;

      if texto[2]='B' then procurar:=true;

      if procurar then begin
        GolpedoPokemon.nivel:=1;
        coluna:=8;
        repeat
          coluna:=coluna+1;
          if texto[coluna]=',' then begin
            seek(AGolpe,0);
            repeat
              read(AGolpe,Golpe);
            until golpe.nome=nome_golpe;
            GolpedoPokemon.golpe:=filepos(AGolpe)-1;
            virgula:=true;
            write(AGolpedoPokemon,GolpedoPokemon);
          end
          else if texto[coluna]=' ' then begin
          if virgula then nome_golpe:=''
          else nome_golpe:=nome_golpe+' ';
          virgula:=false;
          end
          else nome_golpe:=nome_golpe+texto[coluna];
        until(coluna=length(texto));
        if not virgula then begin
          seek(AGolpe,0);
          repeat
            read(AGolpe,Golpe);
          until golpe.nome=nome_golpe;
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
          write(AGolpedoPokemon,GolpedoPokemon);
        end;
        nome_golpe:=''
      end;
    end;
  end;


  procurar:=false;
  nome_golpe:='';
  for linha:=0 to memo7.Lines.Capacity-1 do begin
    texto:=memo7.Lines[linha];
    if texto='' then  procurar:=false
    else begin
      if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
        ProgressBar1.Position:=ProgressBar1.Position+1;
        procurar:=false;
        seek(APokemon,0);
        nome:='';
        coluna:=5;
        while (texto[coluna]<>' ')and(texto[coluna]<>'') do begin
          nome:=nome+texto[coluna];
          coluna:=coluna+1;
        end;
        repeat
          read(APokemon,Pokemon);
        until(Pokemon.nome=nome);
        seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70));
        repeat
          read(AGolpedoPokemon,GolpedoPokemon);
        until(GolpedoPokemon.golpe=400);
        seek(AGolpedoPokemon,filepos(AGolpedoPokemon)-1);
      end;

      if texto[2]='B' then procurar:=true;

      if procurar then begin
        GolpedoPokemon.nivel:=1;
        coluna:=8;
        repeat
          coluna:=coluna+1;
          if texto[coluna]=',' then begin
            seek(AGolpe,0);
            repeat
              read(AGolpe,Golpe);
            until golpe.nome=nome_golpe;
            GolpedoPokemon.golpe:=filepos(AGolpe)-1;
            virgula:=true;
            write(AGolpedoPokemon,GolpedoPokemon);
          end
          else if texto[coluna]=' ' then begin
          if virgula then nome_golpe:=''
          else nome_golpe:=nome_golpe+' ';
          virgula:=false;
          end
          else nome_golpe:=nome_golpe+texto[coluna];
        until(coluna=length(texto));
        if not virgula then begin
          seek(AGolpe,0);
          repeat
            read(AGolpe,Golpe);
          until golpe.nome=nome_golpe;
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
          write(AGolpedoPokemon,GolpedoPokemon);
        end;
        nome_golpe:=''
      end;
    end;
  end;


  procurar:=false;
  nome_golpe:='';
  for linha:=0 to memo8.Lines.Capacity-1 do begin
    texto:=memo8.Lines[linha];
    if texto='' then  procurar:=false
    else begin
      if (texto[1]='0') or (texto[1]='1') or (texto[1]='2') or (texto[1]='3') then begin
        ProgressBar1.Position:=ProgressBar1.Position+1;
        procurar:=false;
        seek(APokemon,0);
        nome:='';
        coluna:=5;
        while (texto[coluna]<>' ')and(texto[coluna]<>'') do begin
          nome:=nome+texto[coluna];
          coluna:=coluna+1;
        end;
        repeat
          read(APokemon,Pokemon);
        until(Pokemon.nome=nome);
        seek(AGolpedoPokemon,((filepos(Apokemon)-1)*70));
        repeat
          read(AGolpedoPokemon,GolpedoPokemon);
        until(GolpedoPokemon.golpe=400);
        seek(AGolpedoPokemon,filepos(AGolpedoPokemon)-1);
      end;

      if texto[2]='B' then procurar:=true;

      if procurar then begin
        GolpedoPokemon.nivel:=1;
        coluna:=8;
        repeat
          coluna:=coluna+1;
          if texto[coluna]=',' then begin
            seek(AGolpe,0);
            repeat
              read(AGolpe,Golpe);
            until golpe.nome=nome_golpe;
            GolpedoPokemon.golpe:=filepos(AGolpe)-1;
            virgula:=true;
            write(AGolpedoPokemon,GolpedoPokemon);
          end
          else if texto[coluna]=' ' then begin
          if virgula then nome_golpe:=''
          else nome_golpe:=nome_golpe+' ';
          virgula:=false;
          end
          else nome_golpe:=nome_golpe+texto[coluna];
        until(coluna=length(texto));
        if not virgula then begin
          seek(AGolpe,0);
          repeat
            read(AGolpe,Golpe);
          until golpe.nome=nome_golpe;
          GolpedoPokemon.golpe:=filepos(AGolpe)-1;
          write(AGolpedoPokemon,GolpedoPokemon);
        end;
        nome_golpe:=''
      end;
    end;
  end;


end;

function atrib:integer;
begin
  valor:='';
  while (texto[coluna]<>'/')and(coluna<=length(texto)) do begin
    valor:=valor+texto[coluna];
    coluna:=coluna+1;
  end;
  atrib:=strtoint(valor);
  while texto[coluna]<>' ' do coluna:=coluna+1;
  coluna:=coluna+1;
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  read(APokemon,Pokemon);
  for linha:=0 to Memo1.Lines.Capacity-1 do begin
     texto:=memo1.Lines[linha];
     if copy(texto,1,11)='Base Stats:' then begin
       read(APokemon,Pokemon);
       coluna:=16;
       pokemon.hp:=atrib;
       pokemon.ataque:=atrib;
       pokemon.defesa:=atrib;
       pokemon.velocidade:=atrib;
       pokemon.espataq:=atrib;
       pokemon.espdef:=atrib;
       seek(Apokemon,filepos(APokemon)-1);
       write(APokemon,Pokemon);
     end;
  end;
  showmessage('Ok');
end;

end.
