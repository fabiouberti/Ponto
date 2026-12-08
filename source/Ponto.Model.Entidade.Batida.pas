unit Ponto.Model.Entidade.Batida;

interface

uses
  System.Generics.Collections,
  Ponto.Model.Entidades.Interfaces;

type
  TUsuario = class
  private
    FNome: string;
  public
    property Nome: string read FNome write FNome;
  end;

  TCliente = class
  private
    FNome: string;
  public
    property Nome: string read FNome write FNome;
  end;

  TProjeto = class
  private
    FNome: string;
    FCliente: TCliente;
  public
    property Nome: string read FNome write FNome;
    property Cliente: TCliente read FCliente write FCliente;
  end;

  TTipoBatida = (Entrada, Saida);

  TBatidaRegistros = class
  private
    FDataHora: TDateTime;
    FTipo: TTipoBatida;
  public
    property DataHora: TDateTime read FDataHora write FDataHora;
    property Tipo: TTipoBatida read FTipo write FTipo;
  end;
  TListaBatidaRegistros = TObjectList<TBatidaRegistros>;
  TBatida = class
  private
    FDataHora: TDateTime;
    FUsuario: TUsuario;
    FProjeto: TProjeto;
    FRegistros: TListaBatidaRegistros;
  public
    constructor Create;
    destructor Destroy;override;
    property DataHora: TDateTime read FDataHora write FDataHora;
    property Usuario: TUsuario read FUsuario write FUsuario;
    property Projeto: TProjeto read FProjeto write FProjeto;
    property Registros: TListaBatidaRegistros read FRegistros write FRegistros;
  end;

implementation

uses
  System.SysUtils;

{ TBatida }

constructor TBatida.Create;
//var
//  lGUID: TGUID;
begin
//  TGUID.Create(lGUID);
//  FGUID :=  GUIDToString(lGuid);
//  FGUID := TGUID.NewGuid.ToString;
  FRegistros := TListaBatidaRegistros.Create;
end;

destructor TBatida.Destroy;
begin
  FRegistros.Free;
  inherited;
end;

end.
