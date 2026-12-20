// Generated Code Do Not Modify
// package org.allbinary.graphics
unit OpenGLBitmapFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Image, PlatformBitmapBase, PlatformBitmapBaseFactory, OpenGLBitmapConfig, OpenGLBitmap;

type
  {AB:TYPES}
  TOpenGLBitmapFactory = class(TPlatformBitmapBaseFactory)
  public
    ARGB_8888: TOpenGLBitmapConfig;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TOpenGLBitmapFactory;
    class function abRead_instance: TOpenGLBitmapFactory; static;
    class property instance: TOpenGLBitmapFactory read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TOpenGLBitmapFactory; static;
        function createBitmap(width: Integer; height: Integer; config: TOpenGLBitmapConfig): TOpenGLBitmap; overload; virtual;
        function decodeStream(inputStream: TInputStream): TOpenGLBitmap; virtual;
        function createBitmap(image_: TImage): TPlatformBitmapBase; overload; override;
  end;

implementation
uses
  NullUtil;


{AB:CODE}

procedure TOpenGLBitmapFactory.InitFields;
begin
  Self.ARGB_8888 := TOpenGLBitmapConfig.Create(TJava.Box(TNullUtil.getInstance().NULL_OBJECT));
end;
class procedure TOpenGLBitmapFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TOpenGLBitmapFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TOpenGLBitmapFactory.abRead_instance: TOpenGLBitmapFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TOpenGLBitmapFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TOpenGLBitmapFactory.getInstance: TOpenGLBitmapFactory;
begin
        Exit(TOpenGLBitmapFactory.instance);
end;
    

function TOpenGLBitmapFactory.createBitmap(width: Integer; height: Integer; config: TOpenGLBitmapConfig): TOpenGLBitmap;
begin
        Exit(TOpenGLBitmap.Create(TJava.Box(TNullUtil.getInstance().NULL_OBJECT)));
end;
    

// throws IOException
function TOpenGLBitmapFactory.decodeStream(inputStream: TInputStream): TOpenGLBitmap;
begin
        Exit(TOpenGLBitmap.Create(TJava.Box(TNullUtil.getInstance().NULL_OBJECT)));
end;
    

function TOpenGLBitmapFactory.createBitmap(image_: TImage): TPlatformBitmapBase;
begin
        Exit(TOpenGLBitmap.Create(TJava.Box(TNullUtil.getInstance().NULL_OBJECT)));
end;

function abConstructTOpenGLBitmapFactory: TObject;
begin
  Result := TOpenGLBitmapFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TOpenGLBitmapFactory, 'org.allbinary.graphics.OpenGLBitmapFactory', @abConstructTOpenGLBitmapFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TOpenGLBitmapFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.OpenGLBitmapFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

