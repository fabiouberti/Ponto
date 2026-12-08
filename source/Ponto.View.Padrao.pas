unit Ponto.View.Padrao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Buttons, Vcl.ExtCtrls,
  Ponto.Repository, Vcl.StdCtrls, uView.Base;

type
  TFViewPadrao = class(TFViewBase)
    pnBotoes: TPanel;
    btnCancelar: TSpeedButton;
    btnSalvar: TSpeedButton;
    procedure btnSalvarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FRepository: TRepository;
    procedure Cancelar;
  strict protected
    procedure ClearFieldsForms;
    procedure Salvar; virtual;
    procedure Validar; virtual; abstract;
    function GetCaption: string; virtual;
  public
    property Repository: TRepository read FRepository write FRepository;
  end;

var
  FViewPadrao: TFViewPadrao;

implementation

{$R *.dfm}

{ TFViewPadrao }

procedure TFViewPadrao.btnCancelarClick(Sender: TObject);
begin
  Cancelar;
end;

procedure TFViewPadrao.btnSalvarClick(Sender: TObject);
begin
  Salvar;
end;

procedure TFViewPadrao.Cancelar;
begin
  Self.Close;
end;

procedure TFViewPadrao.ClearFieldsForms;
begin
  for var lI := 0 to Pred(Self.ComponentCount) do
  begin
    if Self.Components[lI] is TLabeledEdit then
      TLabeledEdit(Self.Components[lI]).Clear;

     if Self.Components[lI] is TCheckBox then
      TCheckBox(Self.Components[lI]).Checked := False;
  end;
end;

procedure TFViewPadrao.FormShow(Sender: TObject);
begin
  Self.Caption := GetCaption;
end;

function TFViewPadrao.GetCaption: string;
begin
  Result := 'Meu form!!';
end;

procedure TFViewPadrao.Salvar;
begin
  Validar;
end;

end.
