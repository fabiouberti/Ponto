unit uModelo.Base;

interface

type
  TModelo = class
  private
    FId: Integer;
    FAtivo: Boolean;
  public
    property Id: Integer read FId write FId;
    property Ativo: Boolean read FAtivo write FAtivo;
  end;

implementation

end.
