{

  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
  
}
// Generated Code Do Not Modify
// package org.allbinary.layer
unit LayerManagerNoDebug;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, LayerManagerLoggingBase;

type
  {AB:TYPES}
  TLayerManagerNoDebug = class(TLayerManagerLoggingBase)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TLayerManagerNoDebug;
    class function abRead_instance: TLayerManagerNoDebug; static;
    class property instance: TLayerManagerNoDebug read abRead_instance;
    constructor Create;
        class function getInstance: TLayerManagerNoDebug; static;
  end;

implementation

{AB:CODE}
class procedure TLayerManagerNoDebug.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TLayerManagerNoDebug.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TLayerManagerNoDebug.abRead_instance: TLayerManagerNoDebug;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TLayerManagerNoDebug.Create;
begin
  inherited Create;
end;
    

class function TLayerManagerNoDebug.getInstance: TLayerManagerNoDebug;
begin
        Exit(TLayerManagerNoDebug.instance);
end;

function abConstructTLayerManagerNoDebug: TObject;
begin
  Result := TLayerManagerNoDebug.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TLayerManagerNoDebug, 'org.allbinary.layer.LayerManagerNoDebug', @abConstructTLayerManagerNoDebug);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TLayerManagerNoDebug.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.layer.LayerManagerNoDebug', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

