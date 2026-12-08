unit Ponto.Modelo.Empresa;

interface

uses
  Data.DB,
  uModelo.Base;

type
  TEmpresa = class(TModelo)
  private
    FNome: string;
    FEMail: string;
    FDtRegistro: TDate;
  public
    property Nome: string read FNome write FNome;
    property DtRegistro: TDate read FDtRegistro write FDtRegistro;
  end;

  TEmpresaHelper = class helper for TEmpresa
    procedure FromDataset(const pDataSet: TDataset);
  end;

implementation

{ TEmpresaHelper }

procedure TEmpresaHelper.FromDataset(const pDataSet: TDataset);
begin
  Id := pDataSet.FieldByName('id').AsInteger;
  Nome := pDataSet.FieldByName('nome').AsString;
  DtRegistro := pDataSet.FieldByName('dt_registro').AsDateTime;
  Ativo := pDataSet.FieldByName('ativa').AsBoolean;
end;

end.
