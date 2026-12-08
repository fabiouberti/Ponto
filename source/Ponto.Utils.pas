unit Ponto.Utils;

interface

uses
  System.Classes,
  System.SysUtils,
  System.NetEncoding,
  Vcl.ExtCtrls,
  FireDAC.Comp.Client;

  procedure Base64ToImage(const pBase64: string; pImage: TImage);
  function ImageToBase64(pImage: TImage): string;

implementation

function ImageToBase64(pImage: TImage): string;
var
  lStream: TMemoryStream;
begin
  Result := '';
  if (pImage = nil) or (pImage.Picture.Graphic = nil) or pImage.Picture.Graphic.Empty then
    Exit;

  lStream := TMemoryStream.Create;
  try
    pImage.Picture.SaveToStream(lStream);
    lStream.Position := 0;
    Result := TNetEncoding.Base64.EncodeBytesToString(lStream.Memory, lStream.Size);
  finally
    lStream.Free;
  end;
end;

procedure Base64ToImage(const pBase64: string; pImage: TImage);
var
  lBytes: TBytes;
  lStream: TBytesStream;
begin
  if pBase64.Trim.IsEmpty then
  begin
    pImage.Picture := nil;
    Exit;
  end;

  lBytes := TNetEncoding.Base64.DecodeStringToBytes(pBase64);
  lStream := TBytesStream.Create(lBytes);
  try
    lStream.Position := 0;
    pImage.Picture.LoadFromStream(lStream);
  finally
    lStream.Free;
  end;
end;

end.
