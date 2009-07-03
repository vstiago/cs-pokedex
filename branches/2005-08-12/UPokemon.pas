unit UPokemon;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, ImgList, ComCtrls, ToolWin, StdCtrls, Buttons, ExtCtrls,
  ExtDlgs;

type
  TPrincipal = class(TForm)
    MainMenu1: TMainMenu;
    Arquivo1: TMenuItem;
    Ajuda1: TMenuItem;
    SobreoAvaliador1: TMenuItem;
    Sair1: TMenuItem;
    Novo1: TMenuItem;
    Salvar1: TMenuItem;
    Voltar1: TMenuItem;
    Exibir1: TMenuItem;
    Localizar1: TMenuItem;
    Avancar1: TMenuItem;
    Inicio1: TMenuItem;
    Fim1: TMenuItem;
    PN2: TMenuItem;
    N1: TMenuItem;
    Inicial1: TMenuItem;
    Curso1: TMenuItem;
    Classe1: TMenuItem;
    Professor1: TMenuItem;
    Disciplina1: TMenuItem;
    ImageList1: TImageList;
    Ir1: TMenuItem;
    PageControl1: TPageControl;
    PageGolpe: TTabSheet;
    PageStatus: TTabSheet;
    Pagedesc: TTabSheet;
    Editar1: TMenuItem;
    Adicionar1: TMenuItem;
    abrir_foto: TOpenPictureDialog;
    PagePokemon: TTabSheet;
    interrogacao: TImage;
    Ed_num: TEdit;
    ed_nome: TEdit;
    ed_especie: TEdit;
    ed_altura: TEdit;
    Ed_peso: TEdit;
    MemoPoke: TMemo;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    PageAbilidade: TTabSheet;
    Memo_Golpe: TMemo;
    Panel2: TPanel;
    FotoPkmn: TImage;
    ListGolpe: TListBox;
    Edit4: TEdit;
    Edit5: TEdit;
    ed_forca: TEdit;
    ed_acerto: TEdit;
    ed_nome2: TEdit;
    Edit9: TEdit;
    ed_pp: TEdit;
    Ed_tipogolpe: TEdit;
    Ed_novonum: TEdit;
    Edit13: TEdit;
    Ed_nome3: TEdit;
    ed_desc_abilid: TEdit;
    Edit18: TEdit;
    ed_abilidade: TEdit;
    Edit20: TEdit;
    Edit6: TEdit;
    Edit7: TEdit;
    Edit8: TEdit;
    Edit10: TEdit;
    Edit11: TEdit;
    Panel1: TPanel;
    Img_hp: TImage;
    Panel3: TPanel;
    Img_ataque: TImage;
    Panel4: TPanel;
    Img_defesa: TImage;
    Panel5: TPanel;
    Img_espataque: TImage;
    Panel6: TPanel;
    Img_espdefesa: TImage;
    Panel7: TPanel;
    Img_velocidade: TImage;
    Tipo1: TMenuItem;
    Golpe1: TMenuItem;
    Abilidade1: TMenuItem;
    list_de: TListBox;
    List_para: TListBox;
    Edit15: TEdit;
    List_como: TListBox;
    List_versao: TListBox;
    Img_Status: TImageList;
    Popup_status: TPopupMenu;
    otimo: TMenuItem;
    bom: TMenuItem;
    Mdio1: TMenuItem;
    ruim: TMenuItem;
    pessimo: TMenuItem;
    img_otimo: TImage;
    Img_bom: TImage;
    Img_medio: TImage;
    Img_ruim: TImage;
    Img_pessimo: TImage;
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
    CBx_Tipo1: TComboBox;
    CBx_Tipo2: TComboBox;
    MemoPoke2: TMemo;
    CBx_Abil: TComboBox;
    Evoluo1: TMenuItem;
    ListaPoke: TListBox;
    LocaNome: TFindDialog;
    Topicos1: TMenuItem;
    RubySaphire1: TMenuItem;
    FireLeaf1: TMenuItem;
    Nome1: TMenuItem;
    Tipo2: TMenuItem;
    Gokpe1: TMenuItem;
    Habilidade1: TMenuItem;
    LocaTipo: TFindDialog;
    LocaHabil: TFindDialog;
    LocaGolpe: TFindDialog;
    procedure SobreoAvaliador1Click(Sender: TObject);
    procedure Sair1Click(Sender: TObject);
    procedure bot_locaClick(Sender: TObject);
    procedure bot_salvClick(Sender: TObject);
    procedure Pbot_atrasClick(Sender: TObject);
    procedure Pbot_frenteClick(Sender: TObject);
    procedure PBot_iniClick(Sender: TObject);
    procedure Inicial1Click(Sender: TObject);
    procedure Curso1Click(Sender: TObject);
    procedure Classe1Click(Sender: TObject);
    procedure Professor1Click(Sender: TObject);
    procedure Disciplina1Click(Sender: TObject);
    procedure CEdit_rmKeyPress(Sender: TObject; var Key: Char);
    procedure ToolBotAddClick(Sender: TObject);
    procedure PageControl1Change(Sender: TObject);
    procedure PfotoDblClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Tipo1Click(Sender: TObject);
    procedure ListaPokeKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ListaPokeMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure Fim1Click(Sender: TObject);
    procedure Img_hpClick(Sender: TObject);
    procedure Img_ataqueClick(Sender: TObject);
    procedure Img_defesaClick(Sender: TObject);
    procedure Img_espataqueClick(Sender: TObject);
    procedure Img_espdefesaClick(Sender: TObject);
    procedure Img_velocidadeClick(Sender: TObject);
    procedure otimoClick(Sender: TObject);
    procedure bomClick(Sender: TObject);
    procedure Mdio1Click(Sender: TObject);
    procedure ruimClick(Sender: TObject);
    procedure pessimoClick(Sender: TObject);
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
    procedure CBx_Tipo1Change(Sender: TObject);
    procedure CBx_Tipo2Change(Sender: TObject);
    procedure Golpe1Click(Sender: TObject);
    procedure ListGolpeKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ListGolpeMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormCanResize(Sender: TObject; var NewWidth,
      NewHeight: Integer; var Resize: Boolean);
    procedure Abilidade1Click(Sender: TObject);
    procedure ed_abilidadeEnter(Sender: TObject);
    procedure CBx_AbilChange(Sender: TObject);
    procedure Evoluo1Click(Sender: TObject);
    procedure ed_alturaKeyPress(Sender: TObject; var Key: Char);
    procedure Ed_novonumChange(Sender: TObject);
    procedure Ed_novonumKeyPress(Sender: TObject; var Key: Char);
    procedure CBx_AbilExit(Sender: TObject);
    procedure Exiba;
    procedure LocaNomeFind(Sender: TObject);
    procedure Topicos1Click(Sender: TObject);
    procedure RubySaphire1Click(Sender: TObject);
    procedure FireLeaf1Click(Sender: TObject);
    procedure Tipo2Click(Sender: TObject);
    procedure LocaTipoFind(Sender: TObject);
    procedure LocaGolpeFind(Sender: TObject);
    procedure LocaHabilFind(Sender: TObject);
    procedure Gokpe1Click(Sender: TObject);
    procedure Habilidade1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function achasub(menor,maior:string):boolean;
    function stringmaior(p,s:string):boolean;
    function atributo(valor:byte):TPicture;

{    procedure Exiba;}
    procedure ExibaGolpe;

    procedure carregar_lista_pokemon;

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
    descabil:string[35];
  end;
  TVersao = record
    texto:string[40];
  end;

var
  Indice,indgolpe:integer;
  pokemon:TPokemon;
  Versao:TVersao;
  AVersao:File of TVersao;
  APokemon:File of TPokemon;
  Golpe:TGolpe;
  AGolpe:File of TGolpe;
  GolpedoPokemon:TGolpedoPokemon;
  AGolpedoPokemon:File of TGolpedoPokemon;
  Tipo:TTipo;
  ATipo:File of TTipo;
  Evolucao:TEvolucao;
  AEvolucao:File of TEvolucao;
  Abilidade:TAbilidade;
  AAbilidade:File of TAbilidade;
  foto:string;
  status:byte;
  mouse:TPoint;
  vetorgolpe:array[0..30]of integer;
  Principal: TPrincipal;

implementation
uses UNvTipo,UGolpe,UAddGolpe,UAbilidade,UEvolucao, sobre, Utopicos;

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

function TPrincipal.atributo(valor:byte):TPicture;
begin
  case valor of
    0:result:=img_pessimo.Picture;
    1:result:=img_ruim.Picture;
    2:result:=img_medio.Picture;
    3:result:=img_bom.Picture;
    4:result:=img_otimo.Picture;
  end;
end;

procedure tPrincipal.carregar_lista_pokemon;
var i:integer;
begin
  seek(apokemon,0);
  i:=0;
  repeat
    read(apokemon,pokemon);
    listapoke.Items.add(inttostr(i)+' - '+pokemon.nome);
    i:=i+1;
  until eof(apokemon);
end;

function nivel(num:integer):string;
begin
  case num of
   0:result:='TM';
   1:result:='Breed';
   2:result:='Nivel:--';
   else result:='Nivel:'+inttostr(num);
  end;
end;

procedure TPrincipal.Exiba;
var i:integer;
begin
  listapoke.ItemIndex:=indice;
  seek(apokemon,indice);
  read(apokemon,pokemon);

  {Versão}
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
  Caption:='PokeDéx: '+pokemon.nome;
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

procedure TPrincipal.ExibaGolpe;
begin
  listgolpe.ItemIndex:=indgolpe;
  seek(AGolpe,vetorgolpe[ListGolpe.ItemIndex]);
  read(Agolpe,golpe);
  ed_tipogolpe.Text:=cbx_tipo1.Items[golpe.tipo];
  ed_pp.Text:=inttostr(golpe.pp);
  if golpe.forca=0 then ed_forca.Text:=''
  else ed_forca.Text:=inttostr(golpe.forca);
  if golpe.acerto=0 then ed_acerto.Text:=''
  else ed_acerto.Text:=inttostr(golpe.acerto);
  memo_golpe.Text:=golpe.desc;
end;

procedure tPrincipal.bot_salvClick(Sender: TObject);
var i:integer;
    poke2:TPokemon;
begin
  if listapoke.Items.Capacity<strtoint(ed_num.Text) then begin
    seek(APokemon,listapoke.Items.Capacity);
    with poke2 do begin
      foto:='';
      num:=0;
      nome:='??????????';
      especie:='??????????';
      abilid:=0;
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
    for i:=listapoke.Items.Capacity to strtoint(ed_num.Text) do begin
      listapoke.Items.Add(inttostr(i)+' - '+'??????????');
      write(Apokemon,poke2);
    end;
  end;
  listapoke.Items[strtoint(ed_num.Text)]:=ed_num.Text+' - '+pokemon.nome;
  seek(APokemon,strtoint(ed_num.Text));
  write(APokemon,pokemon);
end;

procedure tPrincipal.bot_locaClick(Sender: TObject);
begin
  LocaNome.Left:=350;
  LocaNome.Top:=1;
  LocaNome.Execute;
end;

procedure tPrincipal.Pbot_atrasClick(Sender: TObject);
begin
  if listapoke.ItemIndex>0 then
  indice:=listapoke.ItemIndex-1;
  exiba;
end;

procedure tPrincipal.Pbot_frenteClick(Sender: TObject);
begin
  if listapoke.ItemIndex<listapoke.Items.Capacity-1 then
  indice:=listapoke.ItemIndex+1;
  exiba;
end;

procedure tPrincipal.PBot_iniClick(Sender: TObject);
begin
  Indice:=0;
  Exiba;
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

procedure TPrincipal.Curso1Click(Sender: TObject);
begin
  Pagecontrol1.ActivePageIndex:=1;
end;

procedure TPrincipal.Classe1Click(Sender: TObject);
begin
  Pagecontrol1.ActivePageIndex:=2;
end;

procedure TPrincipal.Professor1Click(Sender: TObject);
begin
  Pagecontrol1.ActivePageIndex:=3;
end;

procedure TPrincipal.Disciplina1Click(Sender: TObject);
begin
  Pagecontrol1.ActivePageIndex:=4;
end;

procedure TPrincipal.CEdit_rmKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then begin
    indice:=strtoint(ed_num.Text);
    exiba;
  end;
  if (ord(key)>57) then key:=#0
end;

procedure TPrincipal.PageControl1Change(Sender: TObject);
begin
  salvar1.Enabled:=true;
end;

procedure TPrincipal.PfotoDblClick(Sender: TObject);
begin
  if abrir_foto.Execute then begin
    FotoPkmn.Picture.LoadFromFile(abrir_foto.FileName);
    pokemon.foto:=abrir_foto.FileName
  end
end;

procedure TPrincipal.FormCreate(Sender: TObject);
var i:integer;
begin
{  Abra_os_Arquivos;}
  AssignFile(Apokemon,'C:\Arquivos de Programas\Pokedex\Arquivos\Pokemons.tvs');
  if fileexists('C:\Arquivos de Programas\Pokedex\Arquivos\Pokemons.tvs')then reset(Apokemon)
  else begin
    rewrite(Apokemon);
    pokemon.num:=0;
    pokemon.nome:='MISSINGNO';
    pokemon.red:=true;
    pokemon.blue:=true;
    pokemon.especie:='???';
    write(Apokemon,pokemon);
  end;

  AssignFile(AGolpe,'C:\Arquivos de Programas\Pokedex\Arquivos\Golpe.tvs');
  if fileexists('C:\Arquivos de Programas\Pokedex\Arquivos\Golpe.tvs')then reset(AGolpe)
  else begin
    rewrite(AGolpe);
    golpe.nome:='Absorb';
    golpe.tipo:=7;
    golpe.forca:=20;
    golpe.acerto:=100;
    golpe.pp:=20;
    golpe.desc:='Recupera 1/2 de HP do dano causado ao outro Pokémon';
    write(agolpe,golpe);
  end;

  AssignFile(AGolpedoPokemon,'C:\Arquivos de Programas\Pokedex\Arquivos\GolpePkm.tvs');
  if fileexists('C:\Arquivos de Programas\Pokedex\Arquivos\GolpePkm.tvs')then reset(AGolpedoPokemon)
  else begin
    rewrite(AGolpedoPokemon);
    GolpedoPokemon.golpe:=400;
    for i:=0 to (387*70) do write(Agolpedopokemon,golpedopokemon);
  end;

  AssignFile(ATipo,'C:\Arquivos de Programas\Pokedex\Arquivos\Tipo.tvs');
  if fileexists('C:\Arquivos de Programas\Pokedex\Arquivos\Tipo.tvs')then reset(ATipo)
  else rewrite(ATipo);

  AssignFile(AEvolucao,'C:\Arquivos de Programas\Pokedex\Arquivos\Evolucao.tvs');
  if fileexists('C:\Arquivos de Programas\Pokedex\Arquivos\Evolucao.tvs')then reset(AEvolucao)
  else rewrite(AEvolucao);

  AssignFile(AAbilidade,'C:\Arquivos de Programas\Pokedex\Arquivos\Abilidad.tvs');
  if fileexists('C:\Arquivos de Programas\Pokedex\Arquivos\Abilidad.tvs')then reset(AAbilidade)
  else begin
    rewrite(AAbilidade);
    write(AAbilidade,Abilidade)
  end;

  AssignFile(AVersao,'C:\Arquivos de Programas\Pokedex\Arquivos\Pokedex.tvs');
  if not fileexists('C:\Arquivos de Programas\Pokedex\Arquivos\Pokedex.tvs') then begin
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
  seek(ATipo,0);
  repeat
    read(atipo,tipo);
    cbx_tipo1.Items.Add(tipo.Tipo);
    cbx_tipo2.Items.Add(tipo.Tipo);
  until eof(ATipo);
  seek(AAbilidade,0);
  while not eof(AAbilidade) do begin
    read(aabilidade,abilidade);
    CBx_Abil.Items.Add(abilidade.abil)
  end;
  listapoke.ItemIndex:=0;
  exiba;
end;

procedure TPrincipal.Tipo1Click(Sender: TObject);
begin
  form_novotipo.ShowModal;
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

procedure TPrincipal.Img_hpClick(Sender: TObject);
begin
  status:=1;
  getcursorpos(mouse);
  popup_status.Popup(mouse.x,mouse.y);
end;

procedure TPrincipal.Img_ataqueClick(Sender: TObject);
begin
  status:=2;
  getcursorpos(mouse);
  popup_status.Popup(mouse.x,mouse.y);
end;

procedure TPrincipal.Img_defesaClick(Sender: TObject);
begin
  status:=3;
  getcursorpos(mouse);
  popup_status.Popup(mouse.x,mouse.y);
end;

procedure TPrincipal.Img_espataqueClick(Sender: TObject);
begin
  status:=4;
  getcursorpos(mouse);
  popup_status.Popup(mouse.x,mouse.y);
end;

procedure TPrincipal.Img_espdefesaClick(Sender: TObject);
begin
  status:=5;
  getcursorpos(mouse);
  popup_status.Popup(mouse.x,mouse.y);
end;

procedure TPrincipal.Img_velocidadeClick(Sender: TObject);
begin
  status:=6;
  getcursorpos(mouse);
  popup_status.Popup(mouse.x,mouse.y);
end;

procedure TPrincipal.otimoClick(Sender: TObject);
begin
  case status of
    1:begin
      pokemon.hp:=4;
      img_hp.Picture:=img_otimo.Picture;
    end;
    2:begin
      pokemon.ataque:=4;
      img_ataque.Picture:=img_otimo.Picture;
    end;
    3:begin
      pokemon.defesa:=4;
      img_defesa.Picture:=img_otimo.Picture;
    end;
    4:begin
      pokemon.espataq:=4;
      img_espataque.Picture:=img_otimo.Picture;
    end;
    5:begin
      pokemon.espdef:=4;
      img_espdefesa.Picture:=img_otimo.Picture;
    end;
    6:begin
      pokemon.velocidade:=4;
      img_velocidade.Picture:=img_otimo.Picture;
    end;
  end;
end;

procedure TPrincipal.bomClick(Sender: TObject);
begin
  case status of
    1:begin
      pokemon.hp:=3;
      img_hp.Picture:=img_bom.Picture;
    end;
    2:begin
      pokemon.ataque:=3;
      img_ataque.Picture:=img_bom.Picture;
    end;
    3:begin
      pokemon.defesa:=3;
      img_defesa.Picture:=img_bom.Picture;
    end;
    4:begin
      pokemon.espataq:=3;
      img_espataque.Picture:=img_bom.Picture;
    end;
    5:begin
      pokemon.espdef:=3;
      img_espdefesa.Picture:=img_bom.Picture;
    end;
    6:begin
      pokemon.velocidade:=3;
      img_velocidade.Picture:=img_bom.Picture;
    end;
  end;
end;

procedure TPrincipal.Mdio1Click(Sender: TObject);
begin
  case status of
    1:begin
      pokemon.hp:=2;
      img_hp.Picture:=img_medio.Picture;
    end;
    2:begin
      pokemon.ataque:=2;
      img_ataque.Picture:=img_medio.Picture;
    end;
    3:begin
      pokemon.defesa:=2;
      img_defesa.Picture:=img_medio.Picture;
    end;
    4:begin
      pokemon.espataq:=2;
      img_espataque.Picture:=img_medio.Picture;
    end;
    5:begin
      pokemon.espdef:=2;
      img_espdefesa.Picture:=img_medio.Picture;
    end;
    6:begin
      pokemon.velocidade:=2;
      img_velocidade.Picture:=img_medio.Picture;
    end;
  end;
end;

procedure TPrincipal.ruimClick(Sender: TObject);
begin
  case status of
    1:begin
      pokemon.hp:=1;
      img_hp.Picture:=img_ruim.Picture;
    end;
    2:begin
      pokemon.ataque:=1;
      img_ataque.Picture:=img_ruim.Picture;
    end;
    3:begin
      pokemon.defesa:=1;
      img_defesa.Picture:=img_ruim.Picture;
    end;
    4:begin
      pokemon.espataq:=1;
      img_espataque.Picture:=img_ruim.Picture;
    end;
    5:begin
      pokemon.espdef:=1;
      img_espdefesa.Picture:=img_ruim.Picture;
    end;
    6:begin
      pokemon.velocidade:=1;
      img_velocidade.Picture:=img_ruim.Picture;
    end;
  end;
end;

procedure TPrincipal.pessimoClick(Sender: TObject);
begin
  case status of
    1:begin
      pokemon.hp:=0;
      img_hp.Picture:=img_pessimo.Picture;
    end;
    2:begin
      pokemon.ataque:=0;
      img_ataque.Picture:=img_pessimo.Picture;
    end;
    3:begin
      pokemon.defesa:=0;
      img_defesa.Picture:=img_pessimo.Picture;
    end;
    4:begin
      pokemon.espataq:=0;
      img_espataque.Picture:=img_pessimo.Picture;
    end;
    5:begin
      pokemon.espdef:=0;
      img_espdefesa.Picture:=img_pessimo.Picture;
    end;
    6:begin
      pokemon.velocidade:=0;
      img_velocidade.Picture:=img_pessimo.Picture;
    end;
  end;
end;

procedure TPrincipal.Pokemon1Click(Sender: TObject);
begin
  seek(APokemon,filesize(APokemon));
  ed_num.Text:=inttostr(filesize(APokemon));
  with pokemon do begin
    foto:='';
    num:=filesize(APokemon);
    nome:='??????????';
    especie:='??????????';
    abilid:=0;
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
  listapoke.Items.Add(ed_num.Text+' - '+pokemon.nome);
  write(apokemon,pokemon);
end;

procedure TPrincipal.ed_nomeChange(Sender: TObject);
begin
  pokemon.nome:=ed_nome.Text;
end;

procedure TPrincipal.ed_especieChange(Sender: TObject);
begin
  pokemon.especie:=ed_especie.Text;
end;

procedure TPrincipal.ed_alturaChange(Sender: TObject);
begin
  if ed_altura.Text='' then ed_altura.Text:='0';
  pokemon.altura:=strtofloat(ed_altura.Text);
end;

procedure TPrincipal.Ed_pesoChange(Sender: TObject);
begin
  if ed_peso.Text='' then ed_peso.Text:='0';
  pokemon.peso:=strtofloat(ed_peso.Text);
end;

procedure TPrincipal.MemoPokeChange(Sender: TObject);
begin
  pokemon.desc:=memopoke.Text;
end;

procedure TPrincipal.CBx_Tipo1Change(Sender: TObject);
begin
  pokemon.tipo1:=cbx_tipo1.ItemIndex;
end;

procedure TPrincipal.CBx_Tipo2Change(Sender: TObject);
begin
  pokemon.tipo2:=cbx_tipo2.ItemIndex;
end;

procedure TPrincipal.GREEN1Click(Sender: TObject);
begin
  if pokemon.green then
    list_versao.Items.Delete(list_versao.Items.IndexOf('GREEN'))
  else
    list_versao.Items.Add('GREEN');
  pokemon.green:=not pokemon.green;
end;

procedure TPrincipal.RED1Click(Sender: TObject);
begin
  if pokemon.red then
    list_versao.Items.Delete(list_versao.Items.IndexOf('RED'))
  else
    list_versao.Items.Add('RED');
  pokemon.red:=not pokemon.red;
end;

procedure TPrincipal.BLUE1Click(Sender: TObject);
begin
  if pokemon.blue then
    list_versao.Items.Delete(list_versao.Items.IndexOf('BLUE'))
  else
    list_versao.Items.Add('BLUE');
  pokemon.blue:=not pokemon.blue;
end;

procedure TPrincipal.YELLOW1Click(Sender: TObject);
begin
  if pokemon.yellow then
    list_versao.Items.Delete(list_versao.Items.IndexOf('YELLOW'))
  else
    list_versao.Items.Add('YELLOW');
  pokemon.yellow:=not pokemon.yellow;

end;

procedure TPrincipal.GOLD1Click(Sender: TObject);
begin
  if pokemon.gold then
    list_versao.Items.Delete(list_versao.Items.IndexOf('GOLD'))
  else
    list_versao.Items.Add('GOLD');
  pokemon.gold:=not pokemon.gold;
end;

procedure TPrincipal.SILVER1Click(Sender: TObject);
begin
  if pokemon.silver then
    list_versao.Items.Delete(list_versao.Items.IndexOf('SILVER'))
  else
    list_versao.Items.Add('SILVER');
  pokemon.silver:=not pokemon.silver;
end;

procedure TPrincipal.CRISTAL1Click(Sender: TObject);
begin
  if pokemon.cristal then
    list_versao.Items.Delete(list_versao.Items.IndexOf('CRISTAL'))
  else
    list_versao.Items.Add('CRISTAL');
  pokemon.cristal:=not pokemon.cristal;
end;

procedure TPrincipal.RUBY1Click(Sender: TObject);
begin
  if pokemon.ruby then
    list_versao.Items.Delete(list_versao.Items.IndexOf('RUBY'))
  else
    list_versao.Items.Add('RUBY');
  pokemon.ruby:=not pokemon.ruby;
end;

procedure TPrincipal.SAPHIRE1Click(Sender: TObject);
begin
  if pokemon.safira then
    list_versao.Items.Delete(list_versao.Items.IndexOf('SAPHIRE'))
  else
    list_versao.Items.Add('SAPHIRE');
  pokemon.safira:=not pokemon.safira;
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

procedure TPrincipal.FormCanResize(Sender: TObject; var NewWidth,
  NewHeight: Integer; var Resize: Boolean);
begin
  resize:=false;
end;

procedure TPrincipal.Abilidade1Click(Sender: TObject);
begin
  Form_Abilidade.ShowModal;
end;

procedure TPrincipal.ed_abilidadeEnter(Sender: TObject);
begin
  CBx_Abil.Visible:=true;
  CBx_Abil.SetFocus;
  ed_abilidade.Visible:=false;
end;

procedure TPrincipal.CBx_AbilChange(Sender: TObject);
begin
  pokemon.abilid:=CBx_Abil.ItemIndex;
  seek(AAbilidade,CBx_Abil.ItemIndex);
  read(AAbilidade,Abilidade);
  ed_abilidade.Text:=Abilidade.abil;
  ed_desc_abilid.Text:=Abilidade.descabil;
end;

procedure TPrincipal.Evoluo1Click(Sender: TObject);
begin
  FormEvolucao.ShowModal;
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
begin
  if Ed_novonum.Text='' then Ed_novonum.Text:='0';
  pokemon.num:=strtoint(Ed_novonum.Text)
end;

procedure TPrincipal.Ed_novonumKeyPress(Sender: TObject; var Key: Char);
begin
  if key>#57 then key:=#0
  else begin
    if (key>#32) and (key<#48) then key:=#0;
  end;
end;

procedure TPrincipal.CBx_AbilExit(Sender: TObject);
begin
  CBx_Abil.Visible:=false;
  ed_abilidade.Visible:=true;
end;

procedure TPrincipal.LocaNomeFind(Sender: TObject);
begin
  seek(apokemon,Indice+1);
  if not eof(apokemon) then
    repeat
      read(apokemon,pokemon);
    until eof(apokemon)or achasub(uppercase(LocaNome.FindText),pokemon.nome);
  if eof(APokemon) then begin
    seek(apokemon,0);
    repeat
      read(apokemon,pokemon);
    until (filepos(APokemon)=indice+1) or achasub(uppercase(LocaNome.FindText),pokemon.nome);
    if (filepos(APokemon)=indice+1) then
      showmessage('Não foi encontrado nenhum Registro')
    else begin
      indice:=filepos(apokemon)-1;
      Exiba;
    end
  end
  else begin
    indice:=filepos(apokemon)-1;
    Exiba;
  end
end;

procedure TPrincipal.Topicos1Click(Sender: TObject);
begin
  form1.ShowModal;
end;

procedure TPrincipal.RubySaphire1Click(Sender: TObject);
begin
  RubySaphire1.Checked:=true;
  FireLeaf1.Checked:=false;
  AssignFile(AGolpedoPokemon,'C:\Arquivos de Programas\Pokedex\Arquivos\GolpePkm.tvs');
  reset(AGolpedoPokemon);
  versao.texto:='Ruby/Saphire';
  seek(AVersao,0);
  write(AVersao,Versao)
end;

procedure TPrincipal.FireLeaf1Click(Sender: TObject);
begin
  RubySaphire1.Checked:=false;
  FireLeaf1.Checked:=true;
  AssignFile(AGolpedoPokemon,'C:\Arquivos de Programas\Pokedex\Arquivos\GolpesFrLg.tvs');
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
var achar:boolean;
begin
  locatipo.FindText:=uppercase(locatipo.FindText);
  if (locatipo.FindText='AGUA')or(locatipo.FindText='áGUA')then locatipo.FindText:='ÁGUA';
  if (locatipo.FindText='ACO')or(locatipo.FindText='AçO') then LocaTipo.FindText:='AÇO';
  if (locatipo.FindText='DRAGAO')or(locatipo.FindText='DRAGãO') then LocaTipo.FindText:='DRAGÃO';
  if (LocaTipo.FindText='ELETRICO')or(LocaTipo.FindText='ELéTRICO') then locatipo.FindText:='ELÉTRICO';
  if (locatipo.FindText='PSIQUICO')or(locatipo.FindText='PSíQUICO') then locatipo.FindText:='PSÍQUICO';

  seek(ATipo,1);
  repeat
    read(ATipo,Tipo);
    achar:=achasub(locatipo.FindText,Tipo.Tipo);
  until achar or eof(ATipo);
  if achar then begin
    locatipo.findtext:=Tipo.Tipo;

  seek(apokemon,Indice+1);
  if not eof(apokemon) then
    repeat
      read(apokemon,pokemon);
    until eof(apokemon)or (pokemon.tipo1+1=filepos(ATipo)) or (pokemon.tipo2+1=filepos(atipo));
  if eof(APokemon) then begin
    seek(apokemon,0);
    repeat
      read(apokemon,pokemon);
    until (filepos(APokemon)=indice+1) or (pokemon.tipo1+1=filepos(ATipo)) or (pokemon.tipo2+1=filepos(atipo));
    if (filepos(APokemon)=indice+1) then
      showmessage('Não foi encontrado nenhum Registro')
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
    showmessage('Tipo não encontrado');

end;

procedure TPrincipal.LocaGolpeFind(Sender: TObject);
var achar:boolean;
begin
  screen.Cursor:=crAppStart;
  LocaGolpe.FindText:=uppercase(LocaGolpe.FindText);

  seek(AGolpe,0);
  repeat
    read(AGolpe,Golpe);
  until (LocaGolpe.FindText=Golpe.nome) or eof(AGolpe);

  if (LocaGolpe.FindText=Golpe.nome) then begin
  seek(AGolpedoPokemon,(Indice+1)*70);
  if not eof(AGolpedoPokemon) then
    repeat
      read(AGolpedoPokemon,GolpedoPokemon);
    until eof(AGolpedoPokemon)or (GolpedoPokemon.golpe+1=filepos(AGolpe));
  if eof(AGolpedoPokemon) then begin
    seek(AGolpedoPokemon,0);
    repeat
      read(AGolpedoPokemon,GolpedoPokemon);
    until (filepos(AGolpedoPokemon)=(indice+1)*70) or (GolpedoPokemon.golpe+1=filepos(AGolpe));
    if (filepos(AGolpedoPokemon)=(indice+1)*70) then
      showmessage('Não foi encontrado nenhum Registro')
    else begin
      indice:=(filepos(AGolpedoPokemon)-1) div 70;
      indgolpe:=filepos(AGolpedoPokemon)-((indice*70)+1);
      Exiba;
      PageControl1.ActivePageIndex:=3;
      ListGolpe.SetFocus;
      ExibaGolpe;
    end
  end
  else begin
    indice:=(filepos(AGolpedoPokemon)-1) div 70;
    indgolpe:=filepos(AGolpedoPokemon)-((indice*70)+1);
    Exiba;
    PageControl1.ActivePageIndex:=3;
    ListGolpe.SetFocus;
    ExibaGolpe;
  end
  end

  else
    showmessage('Golpe não encontrado');

  screen.Cursor:=crdefault;

end;

procedure TPrincipal.LocaHabilFind(Sender: TObject);
var achar:boolean;
begin

  LocaHabil.FindText:=uppercase(LocaHabil.FindText);
  seek(AAbilidade,0);
  repeat
    read(AAbilidade,Abilidade);
    achar:=achasub(LocaHabil.FindText,Abilidade.abil);
  until achar or eof(AAbilidade);
  if achar then begin
    LocaHabil.findtext:=Abilidade.abil;

  seek(apokemon,Indice+1);
  if not eof(apokemon) then
    repeat
      read(apokemon,pokemon);
    until eof(apokemon)or (pokemon.abilid+1=filepos(AAbilidade));
  if eof(APokemon) then begin
    seek(apokemon,0);
    repeat
      read(apokemon,pokemon);
    until (filepos(APokemon)=indice+1) or (pokemon.abilid+1=filepos(AAbilidade));
    if (filepos(APokemon)=indice+1) then
      showmessage('Não foi encontrado nenhum Registro')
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
    showmessage('Habilidade não encontrada');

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

end.
