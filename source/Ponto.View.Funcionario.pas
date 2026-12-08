unit Ponto.View.Funcionario;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Ponto.View.Padrao, Vcl.Buttons, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Mask;

type
  TFViewFuncionario = class(TFViewPadrao)
    EdtNomePessoa: TLabeledEdit;
    EdtIdPessoa: TLabeledEdit;
    EdtDescEmpresa: TLabeledEdit;
    EdtIdEmpresa: TLabeledEdit;
    EdtDtInicio: TLabeledEdit;
    EdtPasswordRegister: TLabeledEdit;
    EdtDtFim: TLabeledEdit;
    ChkAtivo: TCheckBox;
    procedure EdtIdPessoaKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
  strict protected
    procedure Salvar; override;
    procedure Validar; override;
    function GetCaption: string; override;
  public
    { Public declarations }
  end;

var
  FViewFuncionario: TFViewFuncionario;

implementation

uses
  Ponto.View.Busca;

{$R *.dfm}

{ TFViewFuncionario }

procedure TFViewFuncionario.EdtIdPessoaKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  lBusca: TFViewSearch;
begin
  inherited;
  if (Key = VK_RETURN) or (StrToIntDef(EdtIdPessoa.Text, -1) > 0) then
  begin
    var lParams: TListFields := TFViewSearch.GetNewListFields;
    lParams.Add(TFieldsSearch.Create('id', 'Código', true, true,true));
    lParams.Add(TFieldsSearch.Create('nome', 'Nome', true, true,true));
    lBusca := TFViewSearch.NewSearch(Repository, 'pessoa', lParams);
    lBusca.Id := StrToIntDef(EdtIdPessoa.Text, -1);
    lBusca.Load;
    if not lBusca.UniqueResult then
    begin
      lBusca.ShowModal;
    end;
    EdtIdPessoa.Text := lBusca.Id.ToString;
    EdtNomePessoa.Text := lBusca.Description;
    lBusca.Free;
  end;
end;

function TFViewFuncionario.GetCaption: string;
begin
  Result := 'Funcionario x Empresa';
end;

procedure TFViewFuncionario.Salvar;
begin
  inherited;

end;

procedure TFViewFuncionario.Validar;
begin
  inherited;

end;

end.
