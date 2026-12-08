unit Ponto.View.Pessoa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Ponto.View.Padrao, Vcl.Buttons, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Mask,
  Ponto.Modelo.Pessoa;

type
  TFViewPessoa = class(TFViewPadrao)
    EdtId: TLabeledEdit;
    EdtFullName: TLabeledEdit;
    ImgFoto: TImage;
    FodPhoto: TFileOpenDialog;
    BtnSelectPhoto: TSpeedButton;
    EdtCaminhoFoto: TLabeledEdit;
    EdtEMail: TLabeledEdit;
    EdtRegisterAt: TLabeledEdit;
    ChkActive: TCheckBox;
    procedure BtnSelectPhotoClick(Sender: TObject);
    procedure EdtIdKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    procedure ObjectToForm(const pValue: TPessoa);
  strict protected
    procedure Salvar; override;
    procedure Validar; override;
    function GetCaption: string; override;
  public
    { Public declarations }
  end;

var
  FViewPessoa: TFViewPessoa;

implementation

uses
jpeg,
  System.IOUtils,
  Vcl.Imaging.pngimage,
  Ponto.Utils;

{$R *.dfm}

procedure TFViewPessoa.BtnSelectPhotoClick(Sender: TObject);
begin
  inherited;
  if FodPhoto.Execute then
  begin
    //todo: add check extension of file
    if TFile.Exists(FodPhoto.FileName) then
    begin
      EdtCaminhoFoto.Text := FodPhoto.FileName;
      ImgFoto.Picture.LoadFromFile(FodPhoto.FileName);
    end;
  end;
end;

procedure TFViewPessoa.EdtIdKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
  begin
    if StrToIntDef(EdtId.Text, -1) > 0 then
    begin
      var lPessoa := Repository.PessoaById(StrToInt(EdtId.Text));
      try
        if lPessoa <> nil then
        begin
          ObjectToForm(lPessoa);
        end;
      finally
        lPessoa.Free;
      end;
    end;
  end;
end;

function TFViewPessoa.GetCaption:string;
begin
  Result := 'Pessoa';
end;

procedure TFViewPessoa.ObjectToForm(const pValue: TPessoa);
begin
  EdtId.Text := pValue.Id.ToString;
  EdtFullName.Text := pValue.Nome;
  Ponto.Utils.Base64ToImage(pValue.Foto, ImgFoto);
  ChkActive.Checked := pValue.Ativo;
  EdtEMail.Text := pValue.EMail;
  EdtRegisterAt.Text := FormatDateTime('dd/mm/yyyy hh:nn:ss', pValue.DtRegistro);
end;

procedure TFViewPessoa.Salvar;
begin
  inherited;
  var lPessoa := TPessoa.Create;
  try
    lPessoa.Id := StrToIntDef(EdtId.Text, -1);
    lPessoa.Nome := EdtFullName.Text;
    lPessoa.Foto := ImageToBase64(ImgFoto);
    lPessoa.EMail := EdtEMail.Text;
    lPessoa.Ativo := ChkActive.Checked;
    lPessoa.DtRegistro := Now;

    var lMsg := string.Empty;

    var lPessoaSaved := Repository.PessoaSave(lPessoa);

    if Assigned(lPessoaSaved) then
    begin
      ShowMessage('Pessoa salva com sucesso!');
    end;
  finally
    lPessoa.Free;
  end;
end;

procedure TFViewPessoa.Validar;
begin
  inherited;
  if Trim(EdtFullName.Text) = string.Empty then
  begin
    raise Exception.Create('Informe o nome completo!');
  end;



end;

end.
