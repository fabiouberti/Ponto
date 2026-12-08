unit Ponto.Repository;

interface

uses
  Data.DB,
  Ponto.Model.Dao,
  Ponto.Modelo.Pessoa,
  Ponto.Modelo.Empresa;

type
  TRepository = class
  strict private
    FDAO: TDAO;
  strict protected
    function GetDAO: TDAO;
  public
    constructor Create(const pDAO: TDAO);
    destructor Destroy; override;
    function PessoaSave(const pPessoa: TPessoa): TPessoa;
    function PessoaById(const pId: Integer): TPessoa;

    function EmpresaSave(const pEmpresa: TEmpresa): TEmpresa;
    function EmpresaById(const pId: Integer): TEmpresa;

    function Busca(const pSQL: string): TDataSet;

  end;
implementation

uses
  System.SysUtils,
  System.StrUtils;

{ TRepository }

function TRepository.Busca(const pSQL: string): TDataSet;
begin
  Result := GetDAO.GetData(pSQL);
end;

constructor TRepository.Create(const pDAO: TDAO);
begin
  FDAO := pDAO;
end;

destructor TRepository.Destroy;
begin
  FDAO.Free;
  inherited;
end;

function TRepository.EmpresaById(const pId: Integer): TEmpresa;
begin

end;

function TRepository.EmpresaSave(const pEmpresa: TEmpresa): TEmpresa;
const
  SQL_INSERT = 'INSERT INTO EMPRESA (nome, ativa) VALUES (%s, %s);' ;
  SQL_UPDATE = 'UPDATE EMPRESA SET nome = %s, ativa = %s WHERE ID = %s ;';
var
  lSQL: string;
  lMessage: string;
begin
  if pEmpresa.Id > 0 then
  begin
    lSQL := Format(SQL_UPDATE, [QuotedStr(pEmpresa.Nome),
                                QuotedStr(IfThen(pEmpresa.Ativo, '1', '0')),
                                pEmpresa.Id.ToString]);
  end
  else
  begin
    lSQL := Format(SQL_INSERT, [QuotedStr(pEmpresa.Nome),
                                QuotedStr(IfThen(pEmpresa.Ativo, '1', '0'))]);
  end;
  GetDAO.ExecutarComandosSQL(lSQL, lMessage);
  var lId := GetDAO.GetLastId('empresa');
  if lId > 0 then
  begin
    var lData := GetDAO.GetData(Format('SELECT * FROM PESSOA WHERE ID = %d', [lId]));
    try
      if lData.RecordCount > 0 then
      begin
        Result := TEmpresa.Create;
        Result.FromDataset(lData);
      end;
    finally
      lData.Free;
    end;
  end;

end;

function TRepository.GetDAO: TDAO;
begin
  if not Assigned(FDAO) then
    raise Exception.Create('DAO NOT DEFINED ON CREATE CLASS REPOSITORY!');
  Result := FDAO;
end;

function TRepository.PessoaById(const pId: Integer): TPessoa;
begin
  var lData := GetDAO.GetData('SELECT * FROM PESSOA WHERE ID = ' + pId.ToString);
  try
    Result := TPessoa.Create;
    Result.FromDataset(lData);
  finally
    lData.Free;
  end;
end;

function TRepository.PessoaSave(const pPessoa: TPessoa): TPessoa;
const
  SQL_INSERT = 'INSERT INTO PESSOA (nome, foto, email, ativa) VALUES (%s, %s, %s, %s);' ;
  SQL_UPDATE = 'UPDATE PESSOA SET nome = %s, foto = %s, email = %s, ativa = %s WHERE ID = %s ;';
var
  lSQL: string;
  lMessage: string;
begin
  if pPessoa.Id > 0 then
  begin
    lSQL := Format(SQL_UPDATE, [QuotedStr(pPessoa.Nome),
                                QuotedStr(pPessoa.Foto),
                                QuotedStr(pPessoa.EMail),
                                QuotedStr(IfThen(pPessoa.Ativo, '1', '0')),
                                pPessoa.Id.ToString]);
  end
  else
  begin
    lSQL := Format(SQL_INSERT, [QuotedStr(pPessoa.Nome),
                                QuotedStr(pPessoa.Foto),
                                QuotedStr(pPessoa.EMail),
                                QuotedStr(IfThen(pPessoa.Ativo, '1', '0'))]);
  end;
  GetDAO.ExecutarComandosSQL(lSQL, lMessage);
  var lId := GetDAO.GetLastId('pessoa');
  if lId > 0 then
  begin
    var lData := GetDAO.GetData(Format('SELECT * FROM PESSOA WHERE ID = %d', [lId]));
    try
      if lData.RecordCount > 0 then
      begin
        Result := TPessoa.Create;
        Result.FromDataset(lData);
      end;
    finally
      lData.Free;
    end;
  end;
end;

end.
