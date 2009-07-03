unit UAddGolpe;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ImgList, ComCtrls, ToolWin;

type
  TAddGolpe = class(TForm)
    CBx_Nivel: TComboBox;
    CBx_Golpe: TComboBox;
    Edit1: TEdit;
    Edit2: TEdit;
    ListGolpe: TListBox;
    ListNivel: TListBox;
    ToolBar1: TToolBar;
    OkButton: TToolButton;
    CancelButton: TToolButton;
    ToolButton3: TToolButton;
    AddButton: TToolButton;
    DeleteButton: TToolButton;
    ToolButton6: TToolButton;
    UpButton: TToolButton;
    DownButton: TToolButton;
    ImageList1: TImageList;
    procedure DeleteButtonClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Bot_adicionarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure ListNivelKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ListNivelMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ListGolpeMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ListGolpeKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BotCimaClick(Sender: TObject);
    procedure BotBaixoClick(Sender: TObject);
    procedure BotCancelClick(Sender: TObject);
    procedure BotOkClick(Sender: TObject);
    procedure FormCanResize(Sender: TObject; var NewWidth,
      NewHeight: Integer; var Resize: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  vetorgolpes:array of integer;
  AddGolpe: TAddGolpe;

implementation
Uses UPokemon;

{$R *.DFM}

procedure TAddGolpe.Bot_adicionarClick(Sender: TObject);
begin
  ListNivel.Items.Add(CBx_Nivel.Text);
  ListGolpe.Items.Add(CBx_Golpe.Text);
{  seek(AGolpedoPokemon,Principal.ListaPoke.ItemIndex*70);
  read(agolpedopokemon,golpedopokemon);
  while (filepos(AGolpedoPokemon)=(Principal.ListaPoke.ItemIndex+1)*70)and
  (golpedopokemon.golpe<400) do begin
    read(agolpedopokemon,golpedopokemon);
    golpedopokemon.golpe:=CBx_Golpe.Items.IndexOf(CBx_Golpe.Text);
    GolpedoPokemon.nivel:=CBx_Nivel.Items.IndexOf(CBx_Nivel.Text);
    write(agolpedopokemon,golpedopokemon);}
end;

procedure TAddGolpe.FormActivate(Sender: TObject);
begin
  setlength(vetorgolpes,100);

  seek(AGolpedoPokemon,Indice*100);
  listgolpe.Clear;
  ListNivel.Clear;
  read(AGolpedoPokemon,golpedopokemon);
  while GolpedoPokemon.golpe<400 do begin
    ListNivel.Items.Add(CBx_Nivel.Items[golpedopokemon.nivel]);
    ListGolpe.Items.Add(CBx_Golpe.Items[golpedopokemon.golpe]);
    read(AGolpedoPokemon,golpedopokemon);
  end;
  setlength(vetorgolpes,listnivel.Items.Capacity);
end;

procedure TAddGolpe.ListNivelKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  ListGolpe.ItemIndex:=ListNivel.ItemIndex;
end;

procedure TAddGolpe.ListNivelMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  ListGolpe.ItemIndex:=ListNivel.ItemIndex;
end;

procedure TAddGolpe.ListGolpeMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  ListNivel.ItemIndex:=ListGolpe.ItemIndex;
end;

procedure TAddGolpe.ListGolpeKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  ListNivel.ItemIndex:=ListGolpe.ItemIndex;
end;

procedure TAddGolpe.BotCimaClick(Sender: TObject);
var aux:string;
begin
  if ListNivel.ItemIndex<>0 then begin
    aux:=ListNivel.Items[ListNivel.ItemIndex];
    ListNivel.Items[ListNivel.ItemIndex]:=ListNivel.Items[ListNivel.itemindex-1];
    ListNivel.Items[ListNivel.ItemIndex-1]:=aux;
    ListNivel.ItemIndex:=ListNivel.ItemIndex-1;
    aux:=ListGolpe.Items[ListGolpe.ItemIndex];
    ListGolpe.Items[ListGolpe.ItemIndex]:=ListGolpe.Items[ListGolpe.itemindex-1];
    ListGolpe.Items[ListGolpe.ItemIndex-1]:=aux;
    ListGolpe.ItemIndex:=ListGolpe.ItemIndex-1;
  end;

end;

procedure TAddGolpe.BotBaixoClick(Sender: TObject);
var aux:string;
begin
  if listGolpe.Items.Capacity-1>listGolpe.ItemIndex then begin
    aux:=listGolpe.Items[listGolpe.ItemIndex];
    listGolpe.Items[listGolpe.ItemIndex]:=listGolpe.Items[listGolpe.itemindex+1];
    listGolpe.Items[listGolpe.ItemIndex+1]:=aux;
    listGolpe.ItemIndex:=listGolpe.ItemIndex+1;
    aux:=listNivel.Items[listNivel.ItemIndex];
    listNivel.Items[listNivel.ItemIndex]:=listNivel.Items[listNivel.itemindex+1];
    listNivel.Items[listNivel.ItemIndex+1]:=aux;
    listNivel.ItemIndex:=listNivel.ItemIndex+1;
  end;
end;

procedure TAddGolpe.BotCancelClick(Sender: TObject);
begin
  close;
end;

procedure TAddGolpe.BotOkClick(Sender: TObject);
var i:byte;
begin
  seek(AGolpedoPokemon,Indice*100);
  i:=0;
  GolpedoPokemon.golpe:=1;
  while (i<ListGolpe.Items.Capacity) do begin
    golpedopokemon.golpe:=CBx_Golpe.Items.IndexOf(ListGolpe.Items[i]);
    GolpedoPokemon.nivel:=CBx_Nivel.Items.IndexOf(ListNivel.Items[i]);
    i:=i+1;
    write(agolpedopokemon,golpedopokemon);
  end;
  GolpedoPokemon.golpe:=400;
  while(filepos(AGolpedoPokemon)<(indice+1)*100) do
    write(agolpedopokemon,golpedopokemon);
{ Principal.Exiba;}
  close;
end;

procedure TAddGolpe.FormCanResize(Sender: TObject; var NewWidth,
  NewHeight: Integer; var Resize: Boolean);
begin
  resize:=false
end;

procedure TAddGolpe.FormCreate(Sender: TObject);
var i :integer;
begin
  for i := 0 to MAXGOLPE-1 do
    cbx_golpe.Items.add(golpe[i].nome);
end;

procedure TAddGolpe.DeleteButtonClick(Sender: TObject);
begin
  ListNivel.Items.Delete(ListNivel.ItemIndex);
  ListGolpe.Items.Delete(ListGolpe.ItemIndex);
end;

end.
