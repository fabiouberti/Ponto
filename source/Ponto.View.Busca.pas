unit Ponto.View.Busca;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, uView.Base, Vcl.StdCtrls,
  Vcl.Mask, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Buttons, Ponto.Repository,
  System.Generics.Collections;

type
  TFieldsSearch = class
  strict protected
    FFieldName: string;
    FFieldDescription: string;
    FFieldSearch: Boolean;
    FFieldList: Boolean;
    FFieldOrder: Boolean;
  public
    constructor Create(const pFieldName: string; const pFieldDescription: string;
      const pFieldSearch: Boolean; const pFieldList: Boolean; const pFieldOrder: Boolean);
    property FieldName: string read FFieldName write FFieldName;
    property FieldDescription: string read FFieldDescription write FFieldDescription;
    property FieldSearch: Boolean read FFieldSearch write FFieldSearch;
    property FieldList: Boolean read FFieldList write FFieldList;
    property FieldOrder: Boolean read FFieldOrder write FFieldOrder;
  end;

  TListFields = TObjectList<TFieldsSearch>;

  TFViewSearch = class(TFViewBase)
    Panel1: TPanel;
    BtnSelect: TSpeedButton;
    BtnCancel: TSpeedButton;
    PnlFilter: TPanel;
    lvDataList: TListView;
    EdtSearch: TLabeledEdit;
    CboSearch: TComboBox;
    BtnSearch: TSpeedButton;
    procedure FormShow(Sender: TObject);
    procedure BtnSearchClick(Sender: TObject);
    procedure BtnCancelClick(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure BtnSelectClick(Sender: TObject);
  strict private
    FTable: string;
    FFields: TListFields;
    FRepository: TRepository;

    procedure LoadData(const pReload: Boolean);
    procedure ValidateParams;
    procedure ConfigureForm;
    function GetSQL: string;
    procedure SelectedItemOK;
  private
    FId: Integer;
    FDescription: string;
    FUniqueResult: Boolean;
  public
    procedure Load;
    function SetTable(const pTable: string): TFViewSearch;
    function SetFields(const pFields: TListFields): TFViewSearch;
    function SetRepository(const pRepository: TRepository): TFViewSearch;
    class function NewSearch(const pRepository: TRepository; const pTable: string; const pFields: TListFields): TFViewSearch;
    class function GetNewListFields: TListFields;
    property Id: Integer read FId write FId;
    property Description: string read FDescription write FDescription;
    property UniqueResult: Boolean read FUniqueResult write FUniqueResult;
  end;

var
  FViewSearch: TFViewSearch;

implementation

{$R *.dfm}

{ TFViewSearch }

procedure TFViewSearch.BtnCancelClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFViewSearch.BtnSearchClick(Sender: TObject);
begin
  inherited;
  LoadData(True);
end;

procedure TFViewSearch.BtnSelectClick(Sender: TObject);
begin
  inherited;
  SelectedItemOK;
end;

procedure TFViewSearch.ConfigureForm;
begin
  CboSearch.Items.Clear;
  lvDataList.Items.Clear;
  lvDataList.Columns.Clear;

  for var lField in FFields do
  begin
    if lField.FieldSearch then
    begin
      CboSearch.Items.Add(lField.FieldName);
    end;

    if lField.FieldList then
    begin
      var lCol := lvDataList.Columns.Add;
       lCol.Caption := lField.FieldDescription;
       lCol.Alignment := taLeftJustify;
       lCol.Width := 160;
    end;
  end;
  if Id <> 0 then
  begin
    CboSearch.ItemIndex := 0;
    EdtSearch.Text := Id.ToString;
  end;

  LoadData(True);

  UniqueResult := lvDataList.Items.Count = 1;
 lvDataList.Items.Item[0].Selected := True;
end;

procedure TFViewSearch.FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_ESCAPE then
    Close;
end;

procedure TFViewSearch.FormShow(Sender: TObject);
begin
  inherited;
  Load;
end;

class function TFViewSearch.GetNewListFields: TListFields;
begin
  Result := TListFields.Create;
end;

function TFViewSearch.GetSQL: string;
const
  SQL = 'SELECT %s FROM %s WHERE 1=1 %s ORDER BY %s ASC';
var
  lFieldsSelect: string;
  lFilter: string;
  lOrder: string;
begin
  for var lField in FFields do
  begin
    if lField.FieldList then
    begin
      lFieldsSelect := lFieldsSelect + ', ' + lField.FieldName;
    end;
    if lField.FieldSearch then
    begin
        if CboSearch.Text = lField.FieldName then
        begin
          lFilter := lFilter + ' and ' + lField.FieldName + ' = ' + EdtSearch.Text;
        end;
    end;

    if lField.FieldOrder then
    begin
      lOrder := lOrder + ', ' + lField.FieldName;
    end;

  end;
  lFieldsSelect := Trim(Copy(lFieldsSelect, Pos(',', lFieldsSelect) + 1));
  lOrder := Trim(Copy(lOrder, Pos(',', lOrder) + 1));
  Result := Format(SQL, [lFieldsSelect, FTable, lFilter, lOrder]);
  Sleep(10);
  //'SELECT , id, nome FROM pessoa WHERE 1=1  and id = :id and nome = :nome ORDER BY , id, nome ASC'
end;

procedure TFViewSearch.Load;
begin
  ValidateParams;
  Self.Caption := Format('Busca: %s ', [FTable]);
  ConfigureForm;
  if UniqueResult then
  begin
    SelectedItemOK;
  end;
end;

procedure TFViewSearch.LoadData(const pReload: Boolean);
begin
  //busca dados no banco
  var lData := FRepository.Busca(GetSQL);
  try
    //atualiza lista
    lvDataList.Items.BeginUpdate;
    lvDataList.Items.clear;
    lvDataList.Items.EndUpdate;
    lvDataList.Items.BeginUpdate;
    lData.First;
    while not lData.Eof do
    begin
      var lLinha := lvDataList.Items.Add;
      lLinha.Caption := lData.Fields[0].AsString;
      for var lI := 1 to Pred(lData.Fields.Count) do
      begin
        lLinha.SubItems.Add(lData.FieldByName(FFields.Items[lI].FieldName).AsString);
      end;
      lData.Next;
    end;

    lvDataList.Items.EndUpdate;
  finally
    lData.Free;
  end;
end;

class function TFViewSearch.NewSearch(const pRepository: TRepository; const pTable: string; const pFields: TListFields): TFViewSearch;
begin
  Result := Self.Create(Application);
  Result.SetTable(pTable).SetFields(pFields);
  Result.SetRepository(pRepository);
end;

function TFViewSearch.SetRepository(const pRepository: TRepository): TFViewSearch;
begin
  Result := Self;
  FRepository := pRepository;
end;

procedure TFViewSearch.SelectedItemOK;
begin
  if lvDataList.Selected <> nil then
  begin
    Id := StrToIntDef(lvDataList.Selected.Caption, -1);
    Description := lvDataList.Selected.SubItems[0];
    Self.Close;
  end
  else
  begin
    ShowMessage('Nada selecionado!');
    Abort;
  end;
end;

function TFViewSearch.SetFields(const pFields: TListFields): TFViewSearch;
begin
  Result := Self;
  FFields := pFields;
end;

function TFViewSearch.SetTable(const pTable: string): TFViewSearch;
begin
  Result := Self;
  FTable := pTable;
end;

procedure TFViewSearch.ValidateParams;
begin
  if FTable = string.Empty then
    raise Exception.Create('Informe a tabela da busca!');

  if FFields.Count <= 0 then
    raise Exception.Create('Informe os campos da busca!');
end;

{ TFieldsSearch }

constructor TFieldsSearch.Create(const pFieldName, pFieldDescription: string; const pFieldSearch, pFieldList, pFieldOrder: Boolean);
begin
  FFieldName := pFieldName;
  FFieldDescription := pFieldDescription;
  FFieldSearch := pFieldSearch;
  FFieldList := pFieldList;
  FFieldOrder := pFieldOrder;
end;

end.
