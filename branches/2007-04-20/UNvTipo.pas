unit UNvTipo;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons;

type
  TForm_NovoTipo = class(TForm)
    Ed_NovoTipo: TEdit;
    Bot_Ok: TButton;
    List_tipo: TListBox;
    Bot_novo: TButton;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    Button1: TButton;
    procedure Bot_OkClick(Sender: TObject);
    procedure Bot_CancelClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure Bot_novoClick(Sender: TObject);
    procedure List_tipoKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure List_tipoMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure Ed_NovoTipoChange(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure FormCanResize(Sender: TObject; var NewWidth,
      NewHeight: Integer; var Resize: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form_NovoTipo: TForm_NovoTipo;

implementation
Uses UPokemon;
{$R *.DFM}

procedure TForm_NovoTipo.Bot_OkClick(Sender: TObject);
var i:byte;
begin
  i:=0;
  seek(atipo,0);
  principal.cbx_tipo1.Clear;
  principal.cbx_tipo2.Clear;
  repeat
    tipo.tipo:=list_tipo.Items[i];
    principal.cbx_tipo1.items.Add(list_tipo.items[i]);
    principal.cbx_tipo2.items.Add(list_tipo.items[i]);
    write(atipo,tipo);
    i:=i+1;
  until list_tipo.Items.Capacity=i;
  close;
end;

procedure TForm_NovoTipo.Bot_CancelClick(Sender: TObject);
begin
  close;
end;

procedure TForm_NovoTipo.FormActivate(Sender: TObject);
var i:byte;
begin
  list_tipo.Clear;
  seek(atipo,0);
  i:=0;
  repeat
    read(atipo,tipo);
    list_tipo.Items[i]:=tipo.tipo;
    i:=i+1;
  until(eof(atipo));
  list_tipo.ItemIndex:=0
end;

procedure TForm_NovoTipo.Bot_novoClick(Sender: TObject);
begin
  tipo.Tipo:=ed_novotipo.Text;
  list_tipo.Items.Add(tipo.tipo);
  ed_novotipo.Text:='';
  ed_novotipo.SetFocus;
end;

procedure TForm_NovoTipo.List_tipoKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  ed_novotipo.Text:=list_tipo.Items[list_tipo.ItemIndex];
end;

procedure TForm_NovoTipo.List_tipoMouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  ed_novotipo.Text:=list_tipo.Items[list_tipo.ItemIndex];
end;

procedure TForm_NovoTipo.Ed_NovoTipoChange(Sender: TObject);
begin
  list_tipo.Items[list_tipo.ItemIndex]:=ed_novotipo.Text;
end;

procedure TForm_NovoTipo.SpeedButton1Click(Sender: TObject);
var aux:string;
begin
  if list_tipo.ItemIndex<>0 then begin
    aux:=list_tipo.Items[list_tipo.ItemIndex];
    list_tipo.Items[list_tipo.ItemIndex]:=list_tipo.Items[list_tipo.itemindex-1];
    list_tipo.Items[list_tipo.ItemIndex-1]:=aux;
    list_tipo.ItemIndex:=list_tipo.ItemIndex-1;
  end;
end;

procedure TForm_NovoTipo.SpeedButton2Click(Sender: TObject);
var aux:string;
begin
  if list_tipo.Items.Capacity-1>list_tipo.ItemIndex then begin
    aux:=list_tipo.Items[list_tipo.ItemIndex];
    list_tipo.Items[list_tipo.ItemIndex]:=list_tipo.Items[list_tipo.itemindex+1];
    list_tipo.Items[list_tipo.ItemIndex+1]:=aux;
    list_tipo.ItemIndex:=list_tipo.ItemIndex+1;
  end;
end;

procedure TForm_NovoTipo.FormCanResize(Sender: TObject; var NewWidth,
  NewHeight: Integer; var Resize: Boolean);
begin
 resize:=false
end;

end.
