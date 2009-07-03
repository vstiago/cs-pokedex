unit ULoca;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls;

type
  TFormLoca = class(TForm)
    Ed_loca: TEdit;
    Bot_Loca: TButton;
    Button2: TButton;
    procedure Bot_LocaClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function achasub(menor,maior:string):boolean;
    procedure Exiba2;
  end;

var
  FormLoca: TFormLoca;

implementation
Uses UPokemon;

{$R *.DFM}

function nivel(num:integer):string;
begin
  case num of
   0:result:='TM';
   1:result:='Breed';
   2:result:='Nivel:--';
   else result:='Nivel:'+inttostr(num);
  end;
end;

function TFormLoca.achasub(menor,maior:string):boolean;
var i,j:byte;
begin
  i:=0;
  if menor='' then result:=true
  else begin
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

procedure TFormLoca.Exiba2;
var i:integer;
begin
  Principal.listapoke.ItemIndex:=indice;
  seek(apokemon,indice);
  read(apokemon,pokemon);

  {Versão}
  with principal do begin
  list_versao.Clear;
  if pokemon.green then list_versao.Items.Add('GREEN');
  if pokemon.red then list_versao.Items.Add('RED');
  if pokemon.blue then list_versao.Items.Add('BLUE');
  if pokemon.yellow then list_versao.Items.Add('YELLOW');
  if pokemon.gold then list_versao.Items.Add('GOLD');
  if pokemon.silver then list_versao.Items.Add('SILVER');
  if pokemon.cristal then list_versao.Items.Add('CRISTAL');
  if pokemon.ruby then list_versao.Items.Add('RUBY');
  if pokemon.safira then list_versao.Items.Add('SAPHIRE');

  {Pokemon}

  ed_num.Text:=inttostr(indice);
  if fileexists(pokemon.foto) then
    fotopkmn.Picture.LoadFromFile(pokemon.foto)
  else
    fotopkmn.Picture:=interrogacao.Picture;
  Ed_novonum.Text:=inttostr(pokemon.num);
  ed_nome.Text:=pokemon.nome;
  ed_nome2.Text:=pokemon.nome;
  ed_nome3.Text:=pokemon.nome;
  curso1.Caption:=pokemon.nome;
{  principal.Caption:='PokeDéx: '+pokemon.nome;}
{  pagedesc.Caption:=pokemon.nome;}
  ed_especie.Text:=pokemon.especie;
  ed_altura.Text:=floattostr(pokemon.altura);
  ed_peso.Text:=floattostr(pokemon.peso);
  memopoke.Text:=pokemon.desc;
  memopoke2.Text:=pokemon.desc;
  cbx_tipo1.ItemIndex:=pokemon.tipo1;
  cbx_tipo2.ItemIndex:=pokemon.tipo2;

  {Status}

  img_hp.Picture:=atributo(pokemon.hp);
  img_ataque.Picture:=atributo(pokemon.ataque);
  Img_defesa.Picture:=atributo(pokemon.defesa);
  Img_espataque.Picture:=atributo(pokemon.espataq);
  Img_espdefesa.Picture:=atributo(pokemon.espdef);
  Img_velocidade.Picture:=atributo(pokemon.velocidade);

  {Evolução}

  list_de.Clear;
  List_para.Clear;
  List_como.Clear;
  seek(AEvolucao,0);
  while not eof(AEvolucao) do begin
    read(AEvolucao,Evolucao);
    if (indice=Evolucao.de) or (indice=Evolucao.para) then begin
      seek(APokemon,evolucao.de);
      read(APokemon,Pokemon);
      list_de.Items.Add(Pokemon.nome);
      seek(APokemon,evolucao.para);
      read(APokemon,Pokemon);
      List_para.Items.Add(Pokemon.nome);
      List_como.Items.Add(Evolucao.como);
    end
  end;
  seek(APokemon,indice);
  read(APokemon,Pokemon);

  {Golpe do Pokemon}

  listgolpe.Clear;
  seek(AGolpedoPokemon,indice*70);
  i:=0;
  read(agolpedopokemon,golpedopokemon);
  while((filepos(AGolpedoPokemon)<(indice+1)*70)) and (GolpedoPokemon.golpe<400) do begin
    vetorgolpe[i]:=GolpedoPokemon.golpe;
    i:=i+1;
    seek(AGolpe,GolpedoPokemon.golpe);
    read(agolpe,golpe);
    ListGolpe.Items.Add(Nivel(GolpedoPokemon.nivel)+' - '+golpe.nome);
    read(agolpedopokemon,golpedopokemon);
  end;

  {Abilidade}

  CBx_Abil.ItemIndex:=pokemon.abilid;
  seek(AAbilidade,pokemon.abilid);
  read(AAbilidade,Abilidade);
  ed_abilidade.Text:=Abilidade.abil;
  ed_desc_abilid.Text:=Abilidade.descabil;
  end;
end;

procedure TFormLoca.Bot_LocaClick(Sender: TObject);
begin
  seek(apokemon,Indice+1);
  if not eof(apokemon) then
    repeat
      read(apokemon,pokemon);
    until eof(apokemon)or achasub(ed_loca.Text,pokemon.nome);
  if eof(APokemon) then begin
    seek(apokemon,0);
    repeat
      read(apokemon,pokemon);
    until (filepos(APokemon)=indice) or achasub(ed_loca.Text,pokemon.nome);
    if (filepos(APokemon)=indice) then
      showmessage('Não foi encontrado mais nenhum Registro')
    else begin
      indice:=filepos(apokemon)-1;
      Exiba2;
    end
  end
  else begin
    indice:=filepos(apokemon)-1;
    Exiba2;
  end
end;

procedure TFormLoca.Button2Click(Sender: TObject);
begin
  close;
end;

procedure TFormLoca.FormActivate(Sender: TObject);
begin
  ed_loca.SetFocus;
end;

{  seek(apokemon,Indice+1);
  if foco='nome' then nome_poke:=ed_nome.Text;
  if foco='nome2' then begin
    nome_poke:=Ed_nome3.Text;
    foco:='nome';
  end;
  if foco='nome3' then begin
  nome_poke:=Ed_nome3.Text;
  foco:='nome';
  end;

  if foco='nome' then begin
    if not eof(apokemon) then
      repeat
        read(apokemon,pokemon);
      until eof(apokemon)or achasub(nome_poke,pokemon.nome);
    if eof(APokemon) then begin
      seek(apokemon,0);
      repeat
        read(apokemon,pokemon);
      until (filepos(APokemon)=indice) or achasub(nome_poke,pokemon.nome);
      if (filepos(APokemon)=indice) then
        showmessage('Não foi encontrado mais nenhum Registro')
      else begin
        indice:=filepos(apokemon)-1;
        Exiba;
      end
    end
    else begin
      indice:=filepos(apokemon)-1;
      Exiba;
    end;
  end
  else
    if foco='numero' then begin
      i:=strtoint(Ed_novonum.Text);
      if not eof(apokemon) then
        repeat
          read(apokemon,pokemon);
        until eof(apokemon)or (pokemon.num=i);
      if eof(APokemon) then begin
        seek(apokemon,0);
        repeat
          read(apokemon,pokemon);
        until (filepos(APokemon)=indice) or (pokemon.num=i);
        if (filepos(APokemon)=indice) then
           showmessage('Não foi encontrado mais nenhum Registro')
        else begin
          indice:=filepos(apokemon)-1;
          Exiba;
        end
      end
      else begin
        indice:=filepos(apokemon)-1;
        Exiba;
      end
    end
    else
      if foco='tipo1' then begin
        i:=CBx_Tipo1.Items.IndexOf(CBx_Tipo1.Text);
        if not eof(apokemon) then
          repeat
            read(apokemon,pokemon);
          until eof(apokemon)or (pokemon.tipo1=i)or(pokemon.tipo2=i);
        if eof(APokemon) then begin
          seek(apokemon,0);
          repeat
            read(apokemon,pokemon);
          until (filepos(APokemon)=indice) or (pokemon.tipo1=i)or(pokemon.tipo2=i);
          if (filepos(APokemon)=indice) then
             showmessage('Não foi encontrado mais nenhum Registro')
          else begin
            indice:=filepos(apokemon)-1;
            Exiba;
          end
        end
        else begin
          indice:=filepos(apokemon)-1;
          Exiba;
        end;
      end;

}
end.
