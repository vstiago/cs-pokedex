unit UGolpe;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Buttons, StdCtrls, ComCtrls, ImgList, ToolWin;

type
  TFormGolpe = class(TForm)
    ToolBar1: TToolBar;
    Bot_salv: TToolButton;
    ToolButton4: TToolButton;
    Bot_loca: TToolButton;
    ToolButton6: TToolButton;
    FindDialog1: TFindDialog;
    Memo_desc: TMemo;
    Edit7: TEdit;
    CBx_Tipo3: TComboBox;
    Edt_forca: TEdit;
    Edt_acerto: TEdit;
    Edt_pp: TEdit;
    Edit9: TEdit;
    Edit5: TEdit;
    Edit4: TEdit;
    Edit1: TEdit;
    ListGolpe2: TListBox;
    Ind_Golpe: TListBox;
    ListaPokes: TListBox;
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure ListGolpe2MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ListGolpe2KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CBx_Tipo3Change(Sender: TObject);
    procedure Edt_forcaChange(Sender: TObject);
    procedure Edt_acertoChange(Sender: TObject);
    procedure Edt_ppChange(Sender: TObject);
    procedure Memo_descChange(Sender: TObject);
    procedure Bot_salvClick(Sender: TObject);
    procedure FormCanResize(Sender: TObject; var NewWidth,
      NewHeight: Integer; var Resize: Boolean);
    procedure Ind_GolpeMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure Ind_GolpeKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Bot_locaClick(Sender: TObject);
    procedure FindDialog1Find(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure exiba_golpe;
  end;

var
  FormGolpe: TFormGolpe;

implementation
Uses UPokemon;
{$R *.DFM}

procedure TFormGolpe.exiba_golpe;
var i:integer;
begin
  cbx_tipo3.ItemIndex:=golpe[listgolpe2.ItemIndex].tipo;
  edt_forca.Text:=inttostr(golpe[listgolpe2.ItemIndex].forca);
  Edt_acerto.Text:=inttostr(Golpe[listgolpe2.ItemIndex].acerto);
  edt_pp.Text:=inttostr(Golpe[listgolpe2.ItemIndex].pp);
  memo_desc.Text:=Golpe[listgolpe2.ItemIndex].desc;

  listapokes.Clear;
  seek(agolpedopokemon,0);
  i:=0;
  repeat
    read(agolpedopokemon,golpedopokemon);
    if golpedopokemon.golpe=400 then begin
      i:=i+1;
      seek(agolpedopokemon,i*100);
    end
    else if golpedopokemon.golpe=listgolpe2.ItemIndex then
           listapokes.Items.Add(principal.nivel(golpedopokemon.nivel)+' '+pokemon[filepos(agolpedopokemon)div 100].nome);
  until eof(agolpedopokemon);
end;

procedure TFormGolpe.FormActivate(Sender: TObject);
begin
  exiba_golpe;
end;

procedure TFormGolpe.ListGolpe2MouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  Ind_Golpe.ItemIndex:=ListGolpe2.ItemIndex;
  exiba_golpe;
end;

procedure TFormGolpe.ListGolpe2KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  Ind_Golpe.ItemIndex:=ListGolpe2.ItemIndex;
  exiba_golpe;
end;

procedure TFormGolpe.CBx_Tipo3Change(Sender: TObject);
begin
  golpe[Ind_Golpe.ItemIndex].tipo:=cbx_tipo3.ItemIndex;
end;

procedure TFormGolpe.Edt_forcaChange(Sender: TObject);
begin
  golpe[Ind_Golpe.ItemIndex].forca:=strtoint(Edt_forca.Text);
end;

procedure TFormGolpe.Edt_acertoChange(Sender: TObject);
begin
  Golpe[Ind_Golpe.ItemIndex].acerto:=strtoint(Edt_acerto.Text);
end;

procedure TFormGolpe.Edt_ppChange(Sender: TObject);
begin
  Golpe[Ind_Golpe.ItemIndex].pp:=strtoint(Edt_pp.Text);
end;

procedure TFormGolpe.Memo_descChange(Sender: TObject);
begin
  golpe[Ind_Golpe.ItemIndex].desc:=Memo_desc.Text;
end;

procedure TFormGolpe.Bot_salvClick(Sender: TObject);
var i:integer;
begin
  i:=listgolpe2.ItemIndex;
  seek(AGolpe,i);
  listgolpe2.Items[i]:=golpe[i].nome;
  write(agolpe,golpe[i]);
end;

procedure TFormGolpe.FormCanResize(Sender: TObject; var NewWidth,
  NewHeight: Integer; var Resize: Boolean);
begin
 resize:=false
end;

procedure TFormGolpe.FormCreate(Sender: TObject);
var i: integer;
begin
  Ind_Golpe.Clear;
  listgolpe2.Clear;
  seek(AGolpe,0);
  for i := 0 to MAXGOLPE do begin
    Ind_Golpe.Items.Add(inttostr(i+1));
    listgolpe2.Items.add(golpe[i].nome);
  end;

  cbx_tipo3.Clear;
  for i := 1 to MAXTIPO do
    cbx_tipo3.Items.Add(Tipo[i].Tipo);
  Ind_Golpe.ItemIndex:=0;
  listgolpe2.ItemIndex:=0;
end;

procedure TFormGolpe.Ind_GolpeMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  ListGolpe2.ItemIndex:=Ind_Golpe.ItemIndex;
  exiba_golpe
end;

procedure TFormGolpe.Ind_GolpeKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  ListGolpe2.ItemIndex:=Ind_Golpe.ItemIndex;
  exiba_golpe
end;

procedure TFormGolpe.Bot_locaClick(Sender: TObject);
begin
  finddialog1.Top:=1;
  finddialog1.Left:=350;
  finddialog1.Execute;
end;

procedure TFormGolpe.FindDialog1Find(Sender: TObject);
var i :integer;
begin
  i := listgolpe2.ItemIndex;
  repeat
    i := i+1;
  until (i > MAXGOLPE) or principal.achasub(uppercase(FindDialog1.FindText),golpe[i].nome);
  if i > MAXGOLPE then begin
    i := 0;
    repeat
      i := i+1;
    until (i = indice) or principal.achasub(uppercase(FindDialog1.FindText),golpe[i].nome);
    if (i = indice) then
      showmessage('Não foi encontrado mais nenhum Registro')
    else begin
      listgolpe2.ItemIndex := i;
      exiba_golpe;
    end
  end
  else begin
    listgolpe2.ItemIndex:=i;
    exiba_golpe;
  end
end;

end.
