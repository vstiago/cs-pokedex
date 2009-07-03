unit UPokemon;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, ImgList, ComCtrls, ToolWin, StdCtrls, Buttons, ExtCtrls,
  ExtDlgs;

const
  MAXPOKE           : integer  = 386;
  MAXTIPO           : integer  =  17;
  MAXGOLPE          : integer = 355;
  MAXGOLPEDOPOKEMON : integer = 38600;
  MAXHABILIDADE     : integer = 77;
  MAXEVOLUCAO       : integer = 184;

type
  TPrincipal = class(TForm)
    MainMenu1: TMainMenu;
    Arquivo1: TMenuItem;
    Ajuda1: TMenuItem;
    SobreoAvaliador1: TMenuItem;
    Sair1: TMenuItem;
    Salvar1: TMenuItem;
    Exibir1: TMenuItem;
    Localizar1: TMenuItem;
    PN2: TMenuItem;
    N1: TMenuItem;
    Inicial1: TMenuItem;
    Classe1: TMenuItem;
    Professor1: TMenuItem;
    Disciplina1: TMenuItem;
    ImageList1: TImageList;
    PageControl1: TPageControl;
    PageGolpe: TTabSheet;
    PageStatus: TTabSheet;
    Editar1: TMenuItem;
    Adicionar1: TMenuItem;
    abrir_foto: TOpenPictureDialog;
    PagePokemon: TTabSheet;
    interrogacao: TImage;
    PageHabilidade: TTabSheet;
    Memo_Golpe: TMemo;
    Panel2: TPanel;
    FotoPkmn: TImage;
    ListGolpe: TListBox;
    Edit4: TEdit;
    Edit5: TEdit;
    ed_forca: TEdit;
    ed_acerto: TEdit;
    Edit9: TEdit;
    ed_pp: TEdit;
    Ed_tipogolpe: TEdit;
    Ed_novonum: TEdit;
    Edit13: TEdit;
    Ed_nome3: TEdit;
    Edit18: TEdit;
    ed_abilidade: TEdit;
    Edit20: TEdit;
    Edit6: TEdit;
    Edit7: TEdit;
    Edit8: TEdit;
    Edit10: TEdit;
    Edit11: TEdit;
    Golpe1: TMenuItem;
    list_evol: TListBox;
    Edit15: TEdit;
    Img_Status: TImageList;
    Popup_versao: TPopupMenu;
    GREEN1: TMenuItem;
    RED1: TMenuItem;
    BLUE1: TMenuItem;
    YELLOW1: TMenuItem;
    GOLD1: TMenuItem;
    SILVER1: TMenuItem;
    CRISTAL1: TMenuItem;
    RUBY1: TMenuItem;
    SAPHIRE1: TMenuItem;
    LocaNome: TFindDialog;
    RubySaphire1: TMenuItem;
    FireLeaf1: TMenuItem;
    Nome1: TMenuItem;
    Tipo2: TMenuItem;
    Gokpe1: TMenuItem;
    Habilidade1: TMenuItem;
    LocaTipo: TFindDialog;
    LocaHabil: TFindDialog;
    LocaGolpe: TFindDialog;
    ListaPoke: TListBox;
    MemoPoke: TMemo;
    Ed_peso: TEdit;
    Ed_num: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit1: TEdit;
    ed_altura: TEdit;
    ed_especie: TEdit;
    ed_nome: TEdit;
    Edit_hp: TEdit;
    Edit_ataque: TEdit;
    Edit_defesa: TEdit;
    Edit_espataque: TEdit;
    Edit_espdefesa: TEdit;
    Edit_velocidade: TEdit;
    List_versao: TListBox;
    Ed_nome2: TEdit;
    Panel1: TPanel;
    FotoShiny: TImage;
    Ed_tipo1: TEdit;
    Ed_tipo2: TEdit;
    ed_abilidade2: TEdit;
    Edit14: TEdit;
    PageCriacao: TTabSheet;
    Memo_Local: TMemo;
    Ed_passos: TEdit;
    Edit22: TEdit;
    Edit23: TEdit;
    Edit24: TEdit;
    Edit25: TEdit;
    Edit26: TEdit;
    ComboBox1: TComboBox;
    ComboBox2: TComboBox;
    ed_desc_abilid: TMemo;
    ed_desc_abilid2: TMemo;
    Criao1: TMenuItem;
    FIRERED1: TMenuItem;
    LEAFGREEN1: TMenuItem;
    EMERALD1: TMenuItem;
    Edit16: TEdit;
    Ed_num2: TEdit;
    procedure SobreoAvaliador1Click(Sender: TObject);
    procedure Sair1Click(Sender: TObject);
    procedure bot_locaClick(Sender: TObject);
    procedure bot_salvClick(Sender: TObject);
    procedure Inicial1Click(Sender: TObject);
    procedure Classe1Click(Sender: TObject);
    procedure Professor1Click(Sender: TObject);
    procedure Disciplina1Click(Sender: TObject);
    procedure ToolBotAddClick(Sender: TObject);
    procedure PageControl1Change(Sender: TObject);
    procedure PfotoDblClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ListaPokeKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ListaPokeMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure Fim1Click(Sender: TObject);
    procedure Pokemon1Click(Sender: TObject);
    procedure ed_nomeChange(Sender: TObject);
    procedure ed_especieChange(Sender: TObject);
    procedure ed_alturaChange(Sender: TObject);
    procedure Ed_pesoChange(Sender: TObject);
    procedure MemoPokeChange(Sender: TObject);
    procedure GREEN1Click(Sender: TObject);
    procedure RED1Click(Sender: TObject);
    procedure BLUE1Click(Sender: TObject);
    procedure YELLOW1Click(Sender: TObject);
    procedure GOLD1Click(Sender: TObject);
    procedure SILVER1Click(Sender: TObject);
    procedure CRISTAL1Click(Sender: TObject);
    procedure RUBY1Click(Sender: TObject);
    procedure SAPHIRE1Click(Sender: TObject);
    procedure List_versaoClick(Sender: TObject);
    procedure Golpe1Click(Sender: TObject);
    procedure ListGolpeKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ListGolpeMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ed_alturaKeyPress(Sender: TObject; var Key: Char);
    procedure Ed_novonumChange(Sender: TObject);
    procedure Ed_novonumKeyPress(Sender: TObject; var Key: Char);
    procedure Exiba;
    procedure LocaNomeFind(Sender: TObject);
    procedure RubySaphire1Click(Sender: TObject);
    procedure FireLeaf1Click(Sender: TObject);
    procedure Tipo2Click(Sender: TObject);
    procedure LocaTipoFind(Sender: TObject);
    procedure LocaGolpeFind(Sender: TObject);
    procedure LocaHabilFind(Sender: TObject);
    procedure Gokpe1Click(Sender: TObject);
    procedure Habilidade1Click(Sender: TObject);
    procedure Edit_hpChange(Sender: TObject);
    procedure Edit_ataqueChange(Sender: TObject);
    procedure Edit_defesaChange(Sender: TObject);
    procedure Edit_espataqueChange(Sender: TObject);
    procedure Edit_espdefesaChange(Sender: TObject);
    procedure Edit_velocidadeChange(Sender: TObject);
    procedure Criao1Click(Sender: TObject);
    procedure Memo_LocalChange(Sender: TObject);
    procedure EMERALD1Click(Sender: TObject);
    procedure FIRERED1Click(Sender: TObject);
    procedure LEAFGREEN1Click(Sender: TObject);
    procedure Ed_numChange(Sender: TObject);
    procedure Ed_num2Change(Sender: TObject);
    procedure FotoShinyDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function achasub(menor,maior:string) :boolean;
    function stringmaior(p,s:string)     :boolean;
    function nivel(num:integer)          :string;

{    procedure Exiba;}
    procedure ExibaGolpe;

    procedure carregar_lista_pokemon;

  end;
type
  TPokemon = record
    foto, shiny :string[255];
    num :integer;
    nome :string[10];
    especie :string[20];
    habil1, habil2 :byte;
    altura, peso :real;
    tipo1, tipo2 :byte;
    desc,local:string[255];
    hp, ataque, defesa, velocidade,
    espataq, espdef : 0..255;
    grupo1, grupo2 : byte;
    machos : real;
    effort : array[0..5] of byte;
    passos : integer;
    green, red, blue, yellow,
    gold, silver, cristal,
    ruby, safira, esmeralda,
    fire, leaf,
    pearl, diamond : boolean;
  end;

  THabilidade = record
    habil:string[15];
    descabil:string[255];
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

  TTipo = record
    Tipo:string[10];
//    fraquezas,forcas:array[0..MAXTIPO] of boolean;
  end;

  TEvolucao = record
    de,para:integer;
    como:string[20];
  end;

  TVersao = record
    texto:string[40];
  end;

var
  Indice, indgolpe: integer;
  pokemon: array[0..386] of TPokemon;
  Versao:TVersao;
  Golpe: array[0..355] of TGolpe;
  GolpedoPokemon: TGolpedoPokemon;
  Tipo:array[0..17] of TTipo;
  Evolucao:array[0..184] of TEvolucao;
  Habilidade:array[0..77] of THabilidade;

  AVersao:File of TVersao;
  APokemon:File of TPokemon;
  AGolpe:File of TGolpe;
  AGolpedoPokemon:File of TGolpedoPokemon;
  ATipo:File of TTipo;
  AEvolucao:File of TEvolucao;
  AHabilidade:File of THabilidade;
  foto:string;
  status:byte;
  mouse:TPoint;
  vetorgolpe:array[0..30]of integer;
  Principal: TPrincipal;

implementation
uses UGolpe, UAddGolpe, sobre;

{$R *.dfm}

function TPrincipal.achasub(menor,maior:string):boolean;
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

function TPrincipal.stringmaior(p,s:string):boolean;
{Retorna verdadeiro se a primeira for menor que a segunda}
var l:byte;
begin
  l:=0;
  p:=p+chr(255);
  s:=s+chr(255);
  repeat
    l:=l+1;
  until (p[l]<>s[l]) or (p[l]=chr(255));
  result:=ord(p[l])<ord(s[l]);
end;

procedure tPrincipal.carregar_lista_pokemon;
var i:integer;
begin
  for i := 0 to MAXPOKE do
    listapoke.Items.add(inttostr(i)+' - '+pokemon[i].nome);
end;

function TPrincipal.nivel(num:integer):string;
begin
  case num of
   0:result:='TM';
   1:result:='Breed';
   2:result:='Nivel:--';
   101:result:='Tutor F/L';
   102:result:='Tutor E';
   else result:='Nivel:'+inttostr(num);
  end;
end;

procedure TPrincipal.Exiba;
var i:integer;
begin
  listapoke.ItemIndex:=indice;
  seek(apokemon,indice);
  read(apokemon,pokemon[indice]);

  {Vers„o}
  list_versao.Clear;
  if pokemon[indice].green then list_versao.Items.Add('GREEN');
  if pokemon[indice].red then list_versao.Items.Add('RED');
  if pokemon[indice].blue then list_versao.Items.Add('BLUE');
  if pokemon[indice].yellow then list_versao.Items.Add('YELLOW');
  if pokemon[indice].gold then list_versao.Items.Add('GOLD');
  if pokemon[indice].silver then list_versao.Items.Add('SILVER');
  if pokemon[indice].cristal then list_versao.Items.Add('CRISTAL');
  if pokemon[indice].ruby then list_versao.Items.Add('RUBY');
  if pokemon[indice].safira then list_versao.Items.Add('SAPHIRE');
  if pokemon[indice].esmeralda then list_versao.Items.Add('EMERALD');
  if pokemon[indice].fire then list_versao.Items.Add('FIRE RED');
  if pokemon[indice].leaf then list_versao.Items.Add('LEAF GREEN');

  {Pokemon}

  ed_num.Text:=inttostr(indice);
  ed_num2.Text:=inttostr(indice);
  if fileexists(pokemon[indice].foto) then
    fotopkmn.Picture.LoadFromFile(pokemon[indice].foto)
  else
    fotopkmn.Picture:=interrogacao.Picture;
  Ed_novonum.Text:=inttostr(pokemon[indice].num);
  ed_nome.Text:=pokemon[indice].nome;
  ed_nome2.Text:=pokemon[indice].nome;
  ed_nome3.Text:=pokemon[indice].nome;
  Caption:='PokeDÈx: '+pokemon[indice].nome;
  ed_especie.Text:=pokemon[indice].especie;
  ed_altura.Text:=floattostr(pokemon[indice].altura);
  ed_peso.Text:=floattostr(pokemon[indice].peso);
  memopoke.Text:=pokemon[indice].desc;
  memo_local.Text:=pokemon[indice].local;

  Ed_tipo1.text:=tipo[Pokemon[indice].tipo1].Tipo;
  Ed_tipo2.text:=Tipo[Pokemon[indice].tipo2].Tipo;

  {Status}

  edit_hp.text:=inttostr(pokemon[indice].hp);
  edit_ataque.text:=inttostr(pokemon[indice].ataque);
  edit_defesa.text:=inttostr(pokemon[indice].defesa);
  edit_espataque.text:=inttostr(pokemon[indice].espataq);
  edit_espdefesa.text:=inttostr(pokemon[indice].espdef);
  edit_velocidade.text:=inttostr(pokemon[indice].velocidade);

  {EvoluÁ„o}

  list_evol.Clear;
  for I := 0 to MAXEVOLUCAO do
    if (indice=Evolucao[i].de) or (indice=Evolucao[i].para) then
      List_evol.Items.Add(pokemon[Evolucao[i].de].nome+'>>'+
                                      evolucao[i].como+'>>'+
                                      pokemon[Evolucao[i].para].nome);
  {Golpe do Pokemon}

  listgolpe.Clear;
  seek(AGolpedoPokemon,indice*100);
  i:=0;
  read(agolpedopokemon,golpedopokemon);
  while((filepos(AGolpedoPokemon)<(indice+1)*100)) and (GolpedoPokemon.golpe<400) do begin
    vetorgolpe[i]:=GolpedoPokemon.golpe;
    i:=i+1;
    ListGolpe.Items.Add(Nivel(GolpedoPokemon.nivel)+' - '+golpe[GolpedoPokemon.golpe].nome);
    read(agolpedopokemon,golpedopokemon);
  end;

  {Habilidade}

  ed_abilidade.Text   :=habilidade[pokemon[indice].habil1].habil;
  ed_desc_abilid.Text :=habilidade[pokemon[indice].habil1].descabil;
  ed_abilidade2.Text  :=habilidade[pokemon[indice].habil2].habil;;
  ed_desc_abilid2.Text:=habilidade[pokemon[indice].habil2].descabil;

  {CriaÁ„o}
  ed_passos.Text:=inttostr(pokemon[indice].passos)+' passos para chocar um ovo';

end;

procedure TPrincipal.ExibaGolpe;
begin
  listgolpe.ItemIndex:=indgolpe;
  ed_tipogolpe.Text:=Tipo[golpe[vetorgolpe[ListGolpe.ItemIndex]].tipo].Tipo;
  ed_pp.Text:=inttostr(golpe[vetorgolpe[ListGolpe.ItemIndex]].pp);
  if golpe[vetorgolpe[ListGolpe.ItemIndex]].forca=0 then ed_forca.Text:=''
  else ed_forca.Text:=inttostr(golpe[vetorgolpe[ListGolpe.ItemIndex]].forca);
  if golpe[vetorgolpe[ListGolpe.ItemIndex]].acerto=0 then ed_acerto.Text:=''
  else ed_acerto.Text:=inttostr(golpe[vetorgolpe[ListGolpe.ItemIndex]].acerto);
  memo_golpe.Text:=golpe[vetorgolpe[ListGolpe.ItemIndex]].desc;
end;

procedure tPrincipal.bot_salvClick(Sender: TObject);
begin
  listapoke.Items[strtoint(ed_num.Text)]:=ed_num.Text+' - '+pokemon[indice].nome;
  seek(APokemon,strtoint(ed_num.Text));
  write(APokemon,pokemon[indice]);
end;

procedure tPrincipal.bot_locaClick(Sender: TObject);
begin
  LocaNome.Left:=350;
  LocaNome.Top:=1;
  LocaNome.Execute;
end;

procedure TPrincipal.ToolBotAddClick(Sender: TObject);
begin
  addgolpe.ShowModal;
end;

procedure tPrincipal.SobreoAvaliador1Click(Sender: TObject);
begin
  sobre.ShowAboutBox;
end;

procedure tPrincipal.Sair1Click(Sender: TObject);
begin
  application.terminate;
end;

procedure TPrincipal.Inicial1Click(Sender: TObject);
begin
  Pagecontrol1.ActivePageIndex:=0;
end;

procedure TPrincipal.Classe1Click(Sender: TObject);
begin
  Pagecontrol1.ActivePageIndex:=1;
end;

procedure TPrincipal.Professor1Click(Sender: TObject);
begin
  Pagecontrol1.ActivePageIndex:=2;
end;

procedure TPrincipal.Disciplina1Click(Sender: TObject);
begin
  Pagecontrol1.ActivePageIndex:=3;
end;


procedure TPrincipal.Criao1Click(Sender: TObject);
begin
  Pagecontrol1.ActivePageIndex:=4;
end;

procedure TPrincipal.PageControl1Change(Sender: TObject);
begin
  salvar1.Enabled:=true;
end;

procedure TPrincipal.PfotoDblClick(Sender: TObject);
begin
  if abrir_foto.Execute then begin
    FotoPkmn.Picture.LoadFromFile(abrir_foto.FileName);
    pokemon[indice].foto:=abrir_foto.FileName
  end
end;

procedure TPrincipal.FormCreate(Sender: TObject);
var i:integer;
begin
{  Abra_os_Arquivos;}
  AssignFile(Apokemon,'Arquivos\Pokemons.tvs');
  if fileexists('Arquivos\Pokemons.tvs')then begin
    reset(Apokemon);
    for i := 0 to MAXPOKE do
      read(APokemon,pokemon[i]);
  end
  else begin
    rewrite(Apokemon);
    pokemon[0].num:=0;
    pokemon[0].nome:='MISSINGNO';
    pokemon[0].red:=true;
    pokemon[0].blue:=true;
    pokemon[0].especie:='???';
    write(Apokemon,pokemon[0]);
  end;

  AssignFile(AGolpe,'Arquivos\Golpe.tvs');
  if fileexists('Arquivos\Golpe.tvs')then begin
    reset(AGolpe);
    for i := 0 to MAXGOLPE-1 do
      read(AGolpe,golpe[i]);
  end
  else begin
    rewrite(AGolpe);
    golpe[0].nome:='Absorb';
    golpe[0].tipo:=7;
    golpe[0].forca:=20;
    golpe[0].acerto:=100;
    golpe[0].pp:=20;
    golpe[0].desc:='Recupera 1/2 de HP do dano causado ao outro PokÈmon';
    write(agolpe,golpe[0]);
  end;

  AssignFile(AGolpedoPokemon,'Arquivos\GolpePkm.tvs');
  if fileexists('Arquivos\GolpePkm.tvs')then reset(AGolpedoPokemon)
  else begin
    rewrite(AGolpedoPokemon);
    GolpedoPokemon.golpe:=400;
    for i:=0 to ((MAXPOKE+1)*100) do write(Agolpedopokemon,golpedopokemon);
  end;

  AssignFile(ATipo,'Arquivos\Tipo.tvs');
  if fileexists('Arquivos\Tipo.tvs')then begin
    reset(ATipo);
    for i := 0 to MAXTIPO do
      read(ATipo,tipo[i]);
  end
  else begin
    rewrite(ATipo);
//    tipo[i].Tipo:=""

  end;

  AssignFile(AEvolucao,'Arquivos\Evolucao.tvs');
  if fileexists('Arquivos\Evolucao.tvs')then begin
    reset(AEvolucao);
    i := 0;
    repeat
      read(AEvolucao,evolucao[i]);
      i := i+1;
    until eof(AEvolucao);
  end
  else rewrite(AEvolucao);

  AssignFile(AHabilidade,'Arquivos\Abilidad2.tvs');
  if fileexists('Arquivos\Abilidad.tvs')then begin
    reset(AHabilidade);
    for i := 0 to MAXHABILIDADE-1 do begin
      read(AHabilidade,habilidade[i]);
    end;
  end
  else rewrite(AHabilidade);

  AssignFile(AVersao,'Arquivos\Pokedex.tvs');
  if not fileexists('Arquivos\Pokedex.tvs') then begin
    rewrite(AVersao);
    Versao.texto:='Ruby/Saphire';
    write(AVersao,Versao);
    seek(AVersao,0);
  end
  else reset(AVersao);
  read(AVersao,Versao);
  if versao.texto[1]='R' then RubySaphire1.Click
  else FireLeaf1.Click;

  carregar_lista_pokemon;
  listapoke.ItemIndex:=0;
  exiba;
end;

procedure TPrincipal.ListaPokeKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  indice:=listapoke.ItemIndex;
  exiba;
end;

procedure TPrincipal.ListaPokeMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  indice:=listapoke.ItemIndex;
  exiba;
end;

procedure TPrincipal.Fim1Click(Sender: TObject);
begin
  Indice:=listapoke.Items.Capacity-1;
  Exiba;
end;

procedure TPrincipal.Pokemon1Click(Sender: TObject);
begin
  seek(APokemon,filesize(APokemon));
  ed_num.Text:=inttostr(filesize(APokemon));
  with pokemon[indice] do begin
    foto:='';
    num:=filesize(APokemon);
    nome:='??????????';
    especie:='??????????';
    habil1:=0;
    altura:=0;
    peso:=0;
    tipo1:=0;
    tipo2:=0;
    desc:='';
    hp:=0;
    ataque:=0;
    defesa:=0;
    velocidade:=0;
    espataq:=0;
    espdef:=0;
    green:=false;
    red:=false;
    blue:=false;
    yellow:=false;
    gold:=false;
    silver:=false;
    cristal:=false;
    ruby:=false;
    safira:=false;
  end;
  listapoke.Items.Add(ed_num.Text+' - '+pokemon[indice].nome);
  write(apokemon,pokemon[indice]);
end;

procedure TPrincipal.ed_nomeChange(Sender: TObject);
begin
  pokemon[indice].nome:=ed_nome.Text;
end;

procedure TPrincipal.ed_especieChange(Sender: TObject);
begin
  pokemon[indice].especie:=ed_especie.Text;
end;

procedure TPrincipal.ed_alturaChange(Sender: TObject);
begin
  if ed_altura.Text='' then ed_altura.Text:='0';
  pokemon[indice].altura:=strtofloat(ed_altura.Text);
end;

procedure TPrincipal.Ed_pesoChange(Sender: TObject);
begin
  if ed_peso.Text='' then ed_peso.Text:='0';
  pokemon[indice].peso:=strtofloat(ed_peso.Text);
end;

procedure TPrincipal.MemoPokeChange(Sender: TObject);
begin
  pokemon[indice].desc:=memopoke.Text;
end;

procedure TPrincipal.GREEN1Click(Sender: TObject);
begin
  if pokemon[indice].green then
    list_versao.Items.Delete(list_versao.Items.IndexOf('GREEN'))
  else
    list_versao.Items.Add('GREEN');
  pokemon[indice].green:=not pokemon[indice].green;
end;

procedure TPrincipal.RED1Click(Sender: TObject);
begin
  if pokemon[indice].red then
    list_versao.Items.Delete(list_versao.Items.IndexOf('RED'))
  else
    list_versao.Items.Add('RED');
  pokemon[indice].red:=not pokemon[indice].red;
end;

procedure TPrincipal.BLUE1Click(Sender: TObject);
begin
  if pokemon[indice].blue then
    list_versao.Items.Delete(list_versao.Items.IndexOf('BLUE'))
  else
    list_versao.Items.Add('BLUE');
  pokemon[indice].blue:=not pokemon[indice].blue;
end;

procedure TPrincipal.YELLOW1Click(Sender: TObject);
begin
  if pokemon[indice].yellow then
    list_versao.Items.Delete(list_versao.Items.IndexOf('YELLOW'))
  else
    list_versao.Items.Add('YELLOW');
  pokemon[indice].yellow:=not pokemon[indice].yellow;

end;

procedure TPrincipal.GOLD1Click(Sender: TObject);
begin
  if pokemon[indice].gold then
    list_versao.Items.Delete(list_versao.Items.IndexOf('GOLD'))
  else
    list_versao.Items.Add('GOLD');
  pokemon[indice].gold:=not pokemon[indice].gold;
end;

procedure TPrincipal.SILVER1Click(Sender: TObject);
begin
  if pokemon[indice].silver then
    list_versao.Items.Delete(list_versao.Items.IndexOf('SILVER'))
  else
    list_versao.Items.Add('SILVER');
  pokemon[indice].silver:=not pokemon[indice].silver;
end;

procedure TPrincipal.CRISTAL1Click(Sender: TObject);
begin
  if pokemon[indice].cristal then
    list_versao.Items.Delete(list_versao.Items.IndexOf('CRISTAL'))
  else
    list_versao.Items.Add('CRISTAL');
  pokemon[indice].cristal:=not pokemon[indice].cristal;
end;

procedure TPrincipal.RUBY1Click(Sender: TObject);
begin
  if pokemon[indice].ruby then
    list_versao.Items.Delete(list_versao.Items.IndexOf('RUBY'))
  else
    list_versao.Items.Add('RUBY');
  pokemon[indice].ruby:=not pokemon[indice].ruby;
end;

procedure TPrincipal.SAPHIRE1Click(Sender: TObject);
begin
  if pokemon[indice].safira then
    list_versao.Items.Delete(list_versao.Items.IndexOf('SAPHIRE'))
  else
    list_versao.Items.Add('SAPHIRE');
  pokemon[indice].safira:=not pokemon[indice].safira;
end;


procedure TPrincipal.EMERALD1Click(Sender: TObject);
begin
  if pokemon[indice].esmeralda then
    list_versao.Items.Delete(list_versao.Items.IndexOf('EMERALD'))
  else
    list_versao.Items.Add('EMERALD');
  pokemon[indice].esmeralda:=not pokemon[indice].esmeralda;

end;

procedure TPrincipal.FIRERED1Click(Sender: TObject);
begin
  if pokemon[indice].fire then
    list_versao.Items.Delete(list_versao.Items.IndexOf('FIRE RED'))
  else
    list_versao.Items.Add('FIRE RED');
  pokemon[indice].fire:=not pokemon[indice].fire;

end;

procedure TPrincipal.LEAFGREEN1Click(Sender: TObject);
begin
  if pokemon[indice].leaf then
    list_versao.Items.Delete(list_versao.Items.IndexOf('LEAF GREEN'))
  else
    list_versao.Items.Add('LEAF GREEN');
  pokemon[indice].leaf:=not pokemon[indice].leaf;
end;

procedure TPrincipal.List_versaoClick(Sender: TObject);
begin
  getcursorpos(mouse);
  popup_versao.Popup(mouse.x,mouse.y);
end;

procedure TPrincipal.Golpe1Click(Sender: TObject);
begin
  formgolpe.ShowModal;
end;

procedure TPrincipal.ListGolpeKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  indgolpe:=ListGolpe.ItemIndex;
  exibagolpe;
end;

procedure TPrincipal.ListGolpeMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  indgolpe:=ListGolpe.ItemIndex;
  exibagolpe;
end;

procedure TPrincipal.ed_alturaKeyPress(Sender: TObject; var Key: Char);
begin
  if key>#57 then key:=#0
  else begin
    if key='.' then key:=',';
    if (key<>',')and (key>#32) and (key<#48) then key:=#0;
  end;
end;

procedure TPrincipal.Ed_novonumChange(Sender: TObject);
var novonum:integer;
    i:integer;
begin
  if Ed_novonum.Text='' then Ed_novonum.Text:='0';

  novonum:=strtoint(Ed_novonum.Text);
  if novonum<=MAXPOKE then begin
    if novonum = 0 then indice:=0
    else begin
      i := 0;
      repeat
        i := i + 1;
      until (pokemon[i].num=novonum)or (i = MAXPOKE);
      indice := i;
    end;
    exiba;
  end;
{ pokemon.num:=strtoint(Ed_novonum.Text);}
end;

procedure TPrincipal.Ed_novonumKeyPress(Sender: TObject; var Key: Char);
begin
  if key>#57 then key:=#0
  else begin
    if (key>#32) and (key<#48) then key:=#0;
  end;
end;

procedure TPrincipal.LocaNomeFind(Sender: TObject);
var i: integer;
begin
  i:= Indice;
  repeat
      i:=i+1;
    until (i>MAXPOKE) or achasub(uppercase(LocaNome.FindText),pokemon[i].nome);
  if i>MAXPOKE then begin
    i := 0;
    repeat
      i := i+1;
    until (i = indice) or achasub(uppercase(LocaNome.FindText),pokemon[i].nome);
    if (i = indice) then
      showmessage('N„o foi encontrado nenhum Registro')
    else begin
      indice := i;
      Exiba;
    end
  end
  else begin
    indice := i;
    Exiba;
  end
end;

procedure TPrincipal.RubySaphire1Click(Sender: TObject);
begin
  RubySaphire1.Checked:=true;
  FireLeaf1.Checked:=false;
  AssignFile(AGolpedoPokemon,'Arquivos\GolpePkm.tvs');
  reset(AGolpedoPokemon);
  versao.texto:='Ruby/Saphire';
  seek(AVersao,0);
  write(AVersao,Versao)
end;

procedure TPrincipal.FireLeaf1Click(Sender: TObject);
begin
  RubySaphire1.Checked:=false;
  FireLeaf1.Checked:=true;
  AssignFile(AGolpedoPokemon,'Arquivos\GolpesFrLg.tvs');
  reset(AGolpedoPokemon);
  versao.texto:='Fire/Leaf';
  seek(AVersao,0);
  write(AVersao,Versao)
end;

procedure TPrincipal.Tipo2Click(Sender: TObject);
begin
  LocaTipo.Left:=350;
  LocaTipo.Top:=1;
  LocaTipo.Execute;
end;

procedure TPrincipal.LocaTipoFind(Sender: TObject);
var achar : boolean;
    i,ip     : integer;
begin
  locatipo.FindText:=uppercase(locatipo.FindText);
  if (locatipo.FindText='AGUA')or(locatipo.FindText='·GUA')then locatipo.FindText:='¡GUA';
  if (locatipo.FindText='ACO')or(locatipo.FindText='AÁO') then LocaTipo.FindText:='A«O';
  if (locatipo.FindText='DRAGAO')or(locatipo.FindText='DRAG„O') then LocaTipo.FindText:='DRAG√O';
  if (LocaTipo.FindText='ELETRICO')or(LocaTipo.FindText='ELÈTRICO') then locatipo.FindText:='EL…TRICO';
  if (locatipo.FindText='PSIQUICO')or(locatipo.FindText='PSÌQUICO') then locatipo.FindText:='PSÕQUICO';

  i:=0;
  repeat
    i := i+1;
    achar:=achasub(locatipo.FindText,Tipo[i].Tipo);
  until achar or (i = MAXTIPO);
  if achar then begin
    locatipo.findtext:=Tipo[i].Tipo;

  ip := indice;
  if ip <= MAXPOKE then
    repeat
      ip := ip+1;
    until (ip > MAXPOKE) or (pokemon[ip].tipo1 = i)
                       or (pokemon[ip].tipo2 = i);
  if ip>MAXPOKE then begin
    ip := 0;
    repeat
      ip := ip+1;
    until (ip = indice) or (pokemon[ip].tipo1 = i)
                        or (pokemon[ip].tipo2 = i);
    if (ip = indice) then
      showmessage('N„o foi encontrado nenhum Registro')
    else begin
      indice:= ip;
      Exiba;
    end
  end
  else begin
    indice:= ip;
    Exiba;
  end
  end
  else
    showmessage('Tipo n„o encontrado');

end;

procedure TPrincipal.LocaGolpeFind(Sender: TObject);
{var achar:boolean;}
var  i: integer;
begin
  screen.Cursor:=crAppStart;
  LocaGolpe.FindText:=uppercase(LocaGolpe.FindText);

  i := -1;
  repeat
    i := i + 1;
  until (LocaGolpe.FindText=Golpe[i].nome) or (i = MAXGOLPE);

  if (LocaGolpe.FindText=Golpe[i].nome) then begin
  seek(AGolpedoPokemon,(Indice+1)*100);
  if not eof(AGolpedoPokemon) then
    indice:=indice+1;
    repeat
      read(AGolpedoPokemon,GolpedoPokemon);
      if golpedopokemon.golpe = 400 then begin
        seek(AGolpedoPokemon,(Indice+1)*100);
        indice:=indice+1;
      end;
    until eof(AGolpedoPokemon)or (GolpedoPokemon.golpe+1=filepos(AGolpe));
  if eof(AGolpedoPokemon) then begin
    seek(AGolpedoPokemon,0);
    repeat
      read(AGolpedoPokemon,GolpedoPokemon);
    until (filepos(AGolpedoPokemon)=(indice+1)*100) or (GolpedoPokemon.golpe+1=filepos(AGolpe));
    if (filepos(AGolpedoPokemon)=(indice+1)*100) then
      showmessage('N„o foi encontrado nenhum Registro')
    else begin
      indice:=(filepos(AGolpedoPokemon)-1) div 100;
      indgolpe:=filepos(AGolpedoPokemon)-((indice*100)+1);
      Exiba;
      {PageControl1.ActivePageIndex:=2;
      ListGolpe.SetFocus;}
      ExibaGolpe;
    end
  end
  else begin
    indice:=(filepos(AGolpedoPokemon)-1) div 100;
    indgolpe:=filepos(AGolpedoPokemon)-((indice*100)+1);
    Exiba;
    {PageControl1.ActivePageIndex:=2;
    ListGolpe.SetFocus;}
    ExibaGolpe;
  end
  end

  else
    showmessage('Golpe n„o encontrado');

  screen.Cursor:=crdefault;

end;

procedure TPrincipal.LocaHabilFind(Sender: TObject);
var achar:boolean;
    ip,i: integer;
begin
  LocaHabil.FindText:=uppercase(LocaHabil.FindText);
  i := 0;
  repeat
    i := i+1;
    achar:=achasub(LocaHabil.FindText,Habilidade[i].habil);
  until achar or (i = MAXHABILIDADE);

  if achar then begin
    LocaHabil.findtext:=Habilidade[i].habil;

    ip := Indice;
    if not eof(apokemon) then
      repeat
        ip := ip+1;
      until (ip = MAXPOKE+1) or(pokemon[ip].habil1=i)
                          or(pokemon[ip].habil2=i);

    if ip = MAXPOKE+1 then begin
      ip := 0;
      repeat
        ip := ip+1;
      until (ip = indice+1) or (pokemon[ip].habil1=i)
                            or(pokemon[ip].habil2=i);

      if (ip = indice+1) then
        showmessage('N„o foi encontrado nenhum Registro')
      else begin
        indice := ip;
        Exiba;
      end
    end
    else begin
      indice := ip;
      Exiba;
    end
  end
  else showmessage('Habilidade n„o encontrada');
end;

procedure TPrincipal.Gokpe1Click(Sender: TObject);
begin
  LocaGolpe.Left:=350;
  LocaGolpe.Top:=1;
  LocaGolpe.Execute;
end;

procedure TPrincipal.Habilidade1Click(Sender: TObject);
begin
  LocaHabil.Left:=350;
  LocaHabil.Top:=1;
  LocaHabil.Execute;
end;

procedure TPrincipal.Edit_hpChange(Sender: TObject);
begin
  pokemon[indice].hp:=strtoint(Edit_hp.Text);
end;

procedure TPrincipal.Edit_ataqueChange(Sender: TObject);
begin
  pokemon[indice].ataque:=strtoint(Edit_ataque.Text);
end;

procedure TPrincipal.Edit_defesaChange(Sender: TObject);
begin
  pokemon[indice].defesa:=strtoint(Edit_defesa.Text);
end;

procedure TPrincipal.Edit_espataqueChange(Sender: TObject);
begin
  pokemon[indice].espataq:=strtoint(Edit_espataque.Text);
end;

procedure TPrincipal.Edit_espdefesaChange(Sender: TObject);
begin
  pokemon[indice].espdef:=strtoint(Edit_espdefesa.Text);
end;

procedure TPrincipal.Edit_velocidadeChange(Sender: TObject);
begin
  pokemon[indice].velocidade:=strtoint(Edit_velocidade.Text);
end;

procedure TPrincipal.Memo_LocalChange(Sender: TObject);
begin
  pokemon[indice].local:=memo_local.Text;
end;

procedure TPrincipal.Ed_numChange(Sender: TObject);
begin
  indice:=strtoint(ed_num.Text);
  if indice<=MAXPOKE then exiba;
end;

procedure TPrincipal.Ed_num2Change(Sender: TObject);
begin
  indice:=strtoint(ed_num2.Text);
  if indice<=MAXPOKE then exiba;
end;

procedure TPrincipal.FotoShinyDblClick(Sender: TObject);
begin
  if abrir_foto.Execute then begin
    FotoPkmn.Picture.LoadFromFile(abrir_foto.FileName);
    pokemon[indice].shiny:=abrir_foto.FileName
  end
end;

end.
