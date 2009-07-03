unit UAbilidade;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls;

type
  TForm_Abilidade = class(TForm)
    Edit18: TEdit;
    ed_desc_abilid: TEdit;
    CBx_abilidade: TComboBox;
    Bot_novo: TButton;
    Bot_salv: TButton;
    Ed_abil: TEdit;
    procedure FormCanResize(Sender: TObject; var NewWidth,
      NewHeight: Integer; var Resize: Boolean);
    procedure FormActivate(Sender: TObject);
    procedure Bot_novoClick(Sender: TObject);
    procedure Bot_salvClick(Sender: TObject);
    procedure CBx_abilidadeChange(Sender: TObject);
    procedure Ed_abilExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ind:integer;
  Form_Abilidade: TForm_Abilidade;

implementation
Uses UPokemon;
{$R *.DFM}

procedure TForm_Abilidade.FormCanResize(Sender: TObject; var NewWidth,
  NewHeight: Integer; var Resize: Boolean);
begin
  resize:=false
end;

procedure TForm_Abilidade.FormActivate(Sender: TObject);
begin
  cbx_abilidade.Clear;
  seek(AAbilidade,0);
  while not eof(AAbilidade) do begin
    read(AAbilidade,abilidade);
    CBx_abilidade.Items.Add(Abilidade.abil)
  end
end;

procedure TForm_Abilidade.Bot_novoClick(Sender: TObject);
begin
  CBx_abilidade.Items.Add('');
  seek(AAbilidade,filesize(AAbilidade));
  Abilidade.abil:='';
  Abilidade.descabil:='';
  write(aabilidade,abilidade);
end;

procedure TForm_Abilidade.Bot_salvClick(Sender: TObject);
begin
  seek(AAbilidade,ind);
  CBx_abilidade.Items[ind]:=Ed_abil.Text;
  CBx_abilidade.Text:=Ed_abil.Text;
  Abilidade.abil:=Ed_abil.Text;
  Abilidade.descabil:=ed_desc_abilid.Text;
  write(AAbilidade,Abilidade);
  Principal.CBx_Abil.Clear;
  seek(AAbilidade,0);
  while not eof(AAbilidade) do begin
    read(AAbilidade,Abilidade);
    Principal.CBx_Abil.Items.Add(Abilidade.abil);
  end;
end;

procedure TForm_Abilidade.CBx_abilidadeChange(Sender: TObject);
begin
  ind:=CBx_abilidade.ItemIndex;
  seek(AAbilidade,ind);
  read(AAbilidade,Abilidade);
  Ed_abil.Text:=CBx_abilidade.Text;
  ed_desc_abilid.Text:=abilidade.descabil;
  ed_abil.Visible:=true;
  ed_abil.SetFocus;
end;

procedure TForm_Abilidade.Ed_abilExit(Sender: TObject);
var i:integer;
begin
  i:=ind;
  CBx_abilidade.Text:=Ed_abil.Text;
  ed_desc_abilid.SetFocus;
  Ed_abil.Visible:=false;
  ind:=i;
end;

end.
