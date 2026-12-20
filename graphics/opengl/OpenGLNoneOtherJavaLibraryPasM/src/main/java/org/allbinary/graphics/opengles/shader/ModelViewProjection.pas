{
 
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.shader
unit ModelViewProjection;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TModelViewProjection = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TModelViewProjection;
    class function abRead_instance: TModelViewProjection; static;
    class property instance: TModelViewProjection read abRead_instance;
    constructor Create;
        class function getInstance: TModelViewProjection; static;
        function get: TArray<Single>; virtual;
  end;

implementation
uses
  NullUtil;


{AB:CODE}
class procedure TModelViewProjection.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TModelViewProjection.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TModelViewProjection.abRead_instance: TModelViewProjection;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TModelViewProjection.Create;
begin
  inherited Create;
end;
    

class function TModelViewProjection.getInstance: TModelViewProjection;
begin
        Exit(TModelViewProjection.instance);
end;
    

function TModelViewProjection.get: TArray<Single>;
begin
        Exit(TNullUtil.getInstance().NULL_FLOAT_ARRAY);
end;

function abConstructTModelViewProjection: TObject;
begin
  Result := TModelViewProjection.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TModelViewProjection, 'org.allbinary.graphics.opengles.shader.ModelViewProjection', @abConstructTModelViewProjection);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TModelViewProjection.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.opengles.shader.ModelViewProjection', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

