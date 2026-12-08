unit Ponto.View.Empresa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Ponto.View.Padrao, Vcl.StdCtrls, Vcl.Mask, Vcl.ExtCtrls, Vcl.Buttons;

type
  TFViewEmpresa = class(TFViewPadrao)
    edtID: TLabeledEdit;
    edtNome: TLabeledEdit;
    chkAtiva: TCheckBox;
  strict protected
    function GetCaption: string; override;
    procedure Salvar; override;
    procedure Validar; override;
  public

  end;

var
  FViewEmpresa: TFViewEmpresa;

implementation

uses
  Ponto.Modelo.Empresa;

{$R *.dfm}

{ TFViewPadrao1 }

function TFViewEmpresa.GetCaption: string;
begin
  Result := 'Empresa';
end;

procedure TFViewEmpresa.Salvar;
begin
  inherited;
  var lEmpresa := TEmpresa.Create;
  try
    lEmpresa.Id := StrToIntDef(edtID.Text, -1);
    lEmpresa.Nome := edtNome.Text;
    lEmpresa.Ativo := chkAtiva.Checked;

    Repository.EmpresaSave(lEmpresa);
    ShowMessage('Empresa criada com sucesso');
    ClearFieldsForms;
  finally
    lEmpresa.Free;
  end;

end;

procedure TFViewEmpresa.Validar;
begin
  inherited;
  if edtNome.Text = string.Empty then
    raise Exception.Create('Campo NOME EMPRESA é obrigatorio.');
end;

end.
