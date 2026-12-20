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
// package org.allbinary.device
unit NullGL10;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GL10, GL;

type
  {AB:TYPES}
  TNullGL10 = class(TInterfacedObject, IGL10, IGL)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_GL10: TNullGL10;
    class function abRead_NULL_GL10: TNullGL10; static;
    class property NULL_GL10: TNullGL10 read abRead_NULL_GL10;
    function JavaObject: TObject;
    constructor Create;
  end;

implementation

{AB:CODE}
class procedure TNullGL10.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_GL10 := TNullGL10.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullGL10.abRead_NULL_GL10: TNullGL10;
begin
  abInitStatics();
  Result := abValue_NULL_GL10;
end;


function TNullGL10.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TNullGL10.Create;
begin
  inherited Create;
end;

function abConstructTNullGL10: TObject;
begin
  Result := TNullGL10.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullGL10, 'org.allbinary.device.NullGL10', @abConstructTNullGL10);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullGL10.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.device.NullGL10', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

