unit Ponto.Modelo.Pessoa;

interface

uses
  Data.DB,
  uModelo.Base;

type
  TPessoa = class(TModelo)
  private
    FNome: string;
    FFoto: string;
    FEMail: string;
    FDtRegistro: TDate;
  public
    property Nome: string read FNome write FNome;
    property Foto: string read FFoto write FFoto;
    property EMail: string read FEMail write FEMail;
    property DtRegistro: TDate read FDtRegistro write FDtRegistro;
  end;

  TPessoaHelper = class helper for Tpessoa
    procedure FromDataset(const pDataSet: TDataset);
  end;

implementation

{ TPessoaHelper }

procedure TPessoaHelper.FromDataset(const pDataSet: TDataset);
begin
  Id := pDataSet.FieldByName('id').AsInteger;
  Nome := pDataSet.FieldByName('nome').AsString;
  EMail := pDataSet.FieldByName('email').AsString;
  Foto := pDataSet.FieldByName('foto').AsString;
  DtRegistro := pDataSet.FieldByName('dt_registro').AsDateTime;
  Ativo := pDataSet.FieldByName('ativa').AsBoolean;
end;

end.
