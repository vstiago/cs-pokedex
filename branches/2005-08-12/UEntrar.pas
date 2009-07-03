unit UEntrar;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, ExtCtrls;

type
  TEntrar = class(TForm)
    usuario: TComboBox;
    Label1: TLabel;
    Bot_OK: TButton;
    Bot_Cancel: TButton;
    edit_senha: TEdit;
    Cbx_classes: TComboBox;
    Label2: TLabel;
    StatusBar1: TStatusBar;
    Timer1: TTimer;
    procedure Bot_CancelClick(Sender: TObject);
    procedure usuarioChange(Sender: TObject);
    procedure Bot_OKClick(Sender: TObject);
    procedure FormCanResize(Sender: TObject; var NewWidth,
      NewHeight: Integer; var Resize: Boolean);
    procedure FormActivate(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function Locausuario(a:string):boolean;
    procedure carregar_classe;
    procedure carregar_usuarios;
    procedure abra_os_arquivos;
  end;
type
  TPokemon = record
    foto:string[255];
    num,antigo:integer;
    nome:string[10];
    especie:string[20];
    abil:string[15];
    descabil:string[30];
    altura,peso:real;
    tipo1,tipo2:integer;
    desc:string[255];
    ataque,defesa,velocidade,
    espataq,espdef:integer;
  end;

  TGolpe = record
    nome:string:string[20];
    tipo,forca,acerto,pp:integer;
    desc:string[100];
  end;

  TGolpedoPokemon = record
    pokemon,golpe,nivel:integer;
  end;

  TTipo = record
    Tipo:string[10]
  end;

var
  pokemon:TPokemon;
  APokemon:File of TPokemon;
  Golpe:TGolpe;
  AGolpe:File of TGolpe;
  GolpedoPokemon:TGolpedoPokemon;
  AGolpedoPokemon:File of TGolpedoPokemon;
  Tipo:TTipo;
  ATipo:File of TTipo;
  padrao:integer;
  Entrar: TEntrar;

implementation
uses Uprofessor,UAluno,UAvaliacao, USenhas;
{$R *.DFM}

function TEntrar.codificar(texto:string):integer;
var i:integer;
begin
  result:=1;
  if length(texto)<>0 then
    for i:=1 to length(texto) do begin
      result:=(ord(texto[i])-57 div i)*result;
    end;
end;

procedure TEntrar.abra_os_arquivos;
begin
  {Abre ou Cria os Arquivos}
  AssignFile(Aprofessor,'C:professor.tvs');
  if FileExists('C:professor.tvs') then reset(Aprofessor)
  else begin
    Rewrite(Aprofessor);
    professor.flag:=true;
    professor.nome:=' ';
    professor.proximo:=1;
    write(Aprofessor,professor);
    professor.proximo:=0;
    write(Aprofessor,professor);
  end;

  AssignFile(AQuestionario,'C:Questionario.tvs');
  if FileExists('C:Questionario.tvs') then reset(AQuestionario)
  else begin
    Rewrite(AQuestionario);
    Questionario.flag:=true;
    Questionario.titulo:=' ';
    Questionario.codigo:=1;
    Questionario.proximo:=1;
    write(AQuestionario,Questionario);
    Questionario.proximo:=0;
    write(AQuestionario,Questionario);
  end;

  AssignFile(Aclasse,'C:classe.tvs');
  if FileExists('C:classe.tvs') then reset(Aclasse)
  else begin
    Rewrite(Aclasse);
    classe.flag:=true;
    classe.codigo:=chr(1);
    classe.confirmados:=0;
    classe.proximo:=1;
    write(aclasse,classe);
    classe.codigo:=chr(254);
    classe.proximo:=0;
    write(aclasse,classe);
  end;

  AssignFile(Acurso,'C:curso.tvs');
  if FileExists('C:curso.tvs') then reset(Acurso)
  else begin
    Rewrite(Acurso);
    curso.flag:=true;
    curso.nome:=chr(0);
    curso.proximo:=1;
    write(Acurso,curso);
    curso.nome:=chr(254);
    curso.proximo:=0;
    write(Acurso,curso);
  end;

  AssignFile(Adisciplina,'C:disciplina.tvs');
  if FileExists('C:disciplina.tvs') then reset(Adisciplina)
  else begin
    Rewrite(Adisciplina);
    disciplina.flag:=true;
    disciplina.nome:=chr(0);
    disciplina.proximo:=1;
    write(Adisciplina,disciplina);
    disciplina.proximo:=0;
    disciplina.nome:=chr(254);
    write(Adisciplina,disciplina);
  end;

  AssignFile(Apergunta,'C:pergunta.tvs');
  if FileExists('C:pergunta.tvs') then reset(Apergunta)
  else begin
    Rewrite(Apergunta);
    pergunta.flag:=true;
    write(Apergunta,pergunta);
    {pergunta.proximo:=0;
    write(Apergunta,pergunta);}
  end;

  AssignFile(AdiscClasse,'C:discclasse.tvs');
  if FileExists('C:discclasse.tvs') then reset(Adiscclasse)
  else begin
    Rewrite(Adiscclasse);
    discclasse.flag:=true;
    write(Adiscclasse,discclasse);
  end;

  AssignFile(AdiscCurso,'C:discCurso.tvs');
  if FileExists('C:discCurso.tvs') then reset(AdiscCurso)
  else begin
    Rewrite(AdiscCurso);
    discCurso.flag:=true;
    write(AdiscCurso,discCurso);
  end;

  AssignFile(Aresposta,'C:resposta.tvs');
  if FileExists('C:resposta.tvs') then reset(Aresposta)
  else begin
    Rewrite(Aresposta);
{    resposta.flag:=true;
    write(Aresposta,resposta);}
  end;

  AssignFile(ASenha,'C:Senha.tvs');
  if FileExists('C:Senha.tvs') then reset(ASenha)
  else begin
    Rewrite(ASenha);
    Senha.flag:=true;
    Senha.usuario:='Aluno';
    Senha.proximo:=1;
    write(ASenha,Senha);
    Senha.usuario:='Cordenador';
    Senha.nivel:=true;
    Senha.senha:=codificar('DELPHI');
    Senha.proximo:=0;
    write(ASenha,senha)
  end;

  assignfile(aresultado,'Resultado.tvs');
  if fileexists('Resultado.tvs') then reset(Aresultado)
  else begin
    rewrite(AResultado);
    seek(aresultado,0);
  end;
end;

procedure TEntrar.carregar_classe;
begin
  cbx_classes.Clear;
  seek(aclasse,0);
  read(aclasse,classe);
  while classe.proximo<>0 do begin
    seek(aclasse,classe.proximo);
    read(aclasse,classe);
    cbx_classes.Items.Add(classe.codigo)
  end; {while}
end;

procedure TEntrar.carregar_usuarios;
begin
  usuarios.cbx_usuarios.Clear;
  usuario.Clear;
  senha.proximo:=0;
  repeat
    seek(asenha,senha.proximo);
    read(asenha,senha);
    usuario.Items.Add(senha.usuario);
    usuarios.cbx_usuarios.Items.Add(senha.usuario);
  until senha.proximo=0;
  usuarios.cbx_usuarios.Items.Delete(0);
end;

function TEntrar.Locausuario(a:string):boolean;
begin
  seek(asenha,0);
    repeat
      read(asenha,senha);
    until eof(asenha) or((a=senha.usuario) and senha.flag);
    result:=((a=senha.usuario)and senha.flag);
end;

procedure TEntrar.Bot_CancelClick(Sender: TObject);
begin
  application.Terminate
end;

procedure TEntrar.usuarioChange(Sender: TObject);
begin
  if usuario.ItemIndex=0 then begin
    edit_senha.Enabled:=false;
    edit_senha.Visible:=false;
    cbx_classes.Visible:=true;
    cbx_classes.Enabled:=true;
    label2.Caption:='Classe';
    carregar_classe;
  end
  else begin
    cbx_classes.Visible:=false;
    cbx_classes.Enabled:=false;
    edit_senha.Enabled:=true;
    edit_senha.Visible:=true;
    label2.Caption:='Senha';
  end;
end;

procedure TEntrar.Bot_OKClick(Sender: TObject);
begin
  if usuario.Text='Aluno' then begin
    Ualuno.cl:=principal.lLocanome(cbx_classes.Text);
    Ualuno.cur:=classe.curso;
    perguntas.ShowModal;
  end
  else begin
    if locausuario(usuario.Text) then begin
      if senha.senha=codificar(edit_senha.Text) then begin
        principal.StatusBar1.Panels[0].Text:=usuario.Text;
        if not senha.nivel then begin
          usuarios.cbx_usuarios.Clear;
          usuarios.cbx_usuarios.Text:=usuario.Text;
        end
        else carregar_usuarios;
        avaliacao.gerar.Enabled:=senha.nivel;
        avaliacao.Bot_padrao.Enabled:=senha.nivel;
        usuarios.bot_novo.Enabled:=senha.nivel;
        principal.MostrarResultados2.Enabled:=filesize(aresultado)>1;
        principal.ImprimirResultadosFinais1.Enabled:=principal.MostrarResultados2.Enabled;
        principal.ShowModal;
      end
      else statusbar1.SimpleText:='Senha Inválida';
      edit_senha.Text:='';
    end;
  end;
  timer1.Enabled:=true
end;

procedure TEntrar.FormCanResize(Sender: TObject; var NewWidth,
  NewHeight: Integer; var Resize: Boolean);
begin
  resize:=false;
end;

procedure TEntrar.FormActivate(Sender: TObject);
begin
  carregar_usuarios;
end;

procedure TEntrar.FormCreate(Sender: TObject);
begin
  abra_os_arquivos;
end;

procedure TEntrar.Timer1Timer(Sender: TObject);
begin
  statusbar1.SimpleText:='';
  timer1.Enabled:=false;
end;

end.
