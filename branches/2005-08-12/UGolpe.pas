unit UGolpe;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Buttons, StdCtrls, ComCtrls, ImgList, ToolWin;

type
  TFormGolpe = class(TForm)
    PageControl1: TPageControl;
    PagelistGolpe: TTabSheet;
    PageGolpes: TTabSheet;
    Edit4: TEdit;
    Edit9: TEdit;
    Edit5: TEdit;
    CBx_Tipo3: TComboBox;
    Edit1: TEdit;
    Edt_forca: TEdit;
    Edt_acerto: TEdit;
    Edt_pp: TEdit;
    edit10: TEdit;
    edt_nome: TEdit;
    Memo_desc: TMemo;
    Edit7: TEdit;
    ListGolpe2: TListBox;
    ToolBar1: TToolBar;
    Bot_salv: TToolButton;
    ToolButton4: TToolButton;
    Bot_loca: TToolButton;
    ToolButton6: TToolButton;
    Bot_ini: TToolButton;
    Bot_ant: TToolButton;
    Bot_pro: TToolButton;
    Bot_fim: TToolButton;
    Ind_Golpe: TListBox;
    FindDialog1: TFindDialog;
    procedure FormActivate(Sender: TObject);
    procedure ListGolpe2MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ListGolpe2KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edt_nomeChange(Sender: TObject);
    procedure CBx_Tipo3Change(Sender: TObject);
    procedure Edt_forcaChange(Sender: TObject);
    procedure Edt_acertoChange(Sender: TObject);
    procedure Edt_ppChange(Sender: TObject);
    procedure Memo_descChange(Sender: TObject);
    procedure Bot_novoClick(Sender: TObject);
    procedure Bot_salvClick(Sender: TObject);
    procedure Bot_exclClick(Sender: TObject);
    procedure Bot_iniClick(Sender: TObject);
    procedure Bot_antClick(Sender: TObject);
    procedure Bot_proClick(Sender: TObject);
    procedure Bot_fimClick(Sender: TObject);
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
begin
  seek(AGolpe,listgolpe2.ItemIndex);
  read(agolpe,golpe);
  edt_nome.Text:=golpe.nome;
  cbx_tipo3.ItemIndex:=golpe.tipo;
  edt_forca.Text:=inttostr(golpe.forca);
  Edt_acerto.Text:=inttostr(Golpe.acerto);
  edt_pp.Text:=inttostr(Golpe.pp);
  memo_desc.Text:=Golpe.desc;
end;

procedure TFormGolpe.FormActivate(Sender: TObject);
begin
  Ind_Golpe.Clear;
  listgolpe2.Clear;
  seek(AGolpe,0);
  repeat
    read(Agolpe,golpe);
    Ind_Golpe.Items.Add(inttostr(filepos(agolpe)));
    listgolpe2.Items.add(golpe.nome)
  until eof(agolpe);
  seek(ATipo,0);
  cbx_tipo3.Clear;
  repeat
    read(atipo,tipo);
    cbx_tipo3.Items.Add(Tipo.Tipo);
  until eof(atipo);
  Ind_Golpe.ItemIndex:=0;
  listgolpe2.ItemIndex:=0;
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

procedure TFormGolpe.edt_nomeChange(Sender: TObject);
begin
  golpe.nome:=edt_nome.Text;
end;

procedure TFormGolpe.CBx_Tipo3Change(Sender: TObject);
begin
  golpe.tipo:=cbx_tipo3.ItemIndex;
end;

procedure TFormGolpe.Edt_forcaChange(Sender: TObject);
begin
  golpe.forca:=strtoint(Edt_forca.Text);
end;

procedure TFormGolpe.Edt_acertoChange(Sender: TObject);
begin
  Golpe.acerto:=strtoint(Edt_acerto.Text);
end;

procedure TFormGolpe.Edt_ppChange(Sender: TObject);
begin
  Golpe.pp:=strtoint(Edt_pp.Text);
end;

procedure TFormGolpe.Memo_descChange(Sender: TObject);
begin
  golpe.desc:=Memo_desc.Text;
end;

procedure TFormGolpe.Bot_novoClick(Sender: TObject);
begin
  with golpe do begin
    nome:='??????????';
    tipo:=0;
    forca:=0;
    acerto:=0;
    pp:=0;
    desc:='';
  end;
  Ind_Golpe.Items.Add(inttostr(listgolpe2.Items.Capacity+1));
  listgolpe2.Items.Add('??????????');
  seek(agolpe,filesize(agolpe));
  write(agolpe,golpe);
  listgolpe2.ItemIndex:=listgolpe2.Items.Capacity-1;
  exiba_golpe;
  if pagecontrol1.ActivePageIndex=1 then
    edt_nome.SetFocus;
end;

procedure TFormGolpe.Bot_salvClick(Sender: TObject);
var i:integer;
begin
  i:=listgolpe2.ItemIndex;
  seek(AGolpe,i);
  listgolpe2.Items[i]:=golpe.nome;
  write(agolpe,golpe);
end;

procedure TFormGolpe.Bot_exclClick(Sender: TObject);
begin
  with golpe do begin
    nome:='??????????';
    tipo:=0;
    forca:=0;
    acerto:=0;
    pp:=0;
    desc:='';
  end;
  bot_salv.Click;
end;

procedure TFormGolpe.Bot_iniClick(Sender: TObject);
begin
  ind_golpe.ItemIndex:=0;
  listgolpe2.ItemIndex:=0;
  exiba_golpe;
end;

procedure TFormGolpe.Bot_antClick(Sender: TObject);
begin
  if listgolpe2.ItemIndex>0 then begin
    ind_golpe.ItemIndex:=listgolpe2.ItemIndex-1;
    listgolpe2.ItemIndex:=listgolpe2.ItemIndex-1;
  end;
  exiba_golpe;
end;

procedure TFormGolpe.Bot_proClick(Sender: TObject);
begin
  if listgolpe2.ItemIndex<listgolpe2.Items.Capacity-1 then begin
    ind_golpe.ItemIndex:=listgolpe2.ItemIndex+1;
    listgolpe2.ItemIndex:=listgolpe2.ItemIndex+1;
  end;
  exiba_golpe;
end;

procedure TFormGolpe.Bot_fimClick(Sender: TObject);
begin
  ind_golpe.ItemIndex:=listgolpe2.Items.Capacity-1;
  listgolpe2.ItemIndex:=listgolpe2.Items.Capacity-1;
  exiba_golpe;
end;

procedure TFormGolpe.FormCanResize(Sender: TObject; var NewWidth,
  NewHeight: Integer; var Resize: Boolean);
begin
 resize:=false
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
var indice:integer;
begin
  indice:=listgolpe2.ItemIndex;
  seek(agolpe,indice+1);
  if not eof(agolpe) then
    repeat
      read(agolpe,golpe);
    until eof(agolpe)or principal.achasub(uppercase(FindDialog1.FindText),golpe.nome);
  if eof(agolpe) then begin
    seek(agolpe,0);
    repeat
      read(agolpe,golpe);
    until (filepos(agolpe)=indice) or principal.achasub(uppercase(FindDialog1.FindText),golpe.nome);
    if (filepos(agolpe)=indice) then
      showmessage('Não foi encontrado mais nenhum Registro')
    else begin
      listgolpe2.ItemIndex:=filepos(agolpe)-1;
      exiba_golpe;
    end
  end
  else begin
    listgolpe2.ItemIndex:=filepos(agolpe)-1;
    exiba_golpe;
  end
end;

end.
