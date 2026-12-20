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
// package org.allbinary.logic.io
unit NullCloseable;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TNullCloseable = class(TInterfacedObject, ICloseable)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_CLOSEABLE: TNullCloseable;
    class function abRead_NULL_CLOSEABLE: TNullCloseable; static;
    class property NULL_CLOSEABLE: TNullCloseable read abRead_NULL_CLOSEABLE;
    function JavaObject: TObject;
    constructor Create;
        procedure close; virtual;
  end;

implementation

{AB:CODE}
class procedure TNullCloseable.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_CLOSEABLE := TNullCloseable.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullCloseable.abRead_NULL_CLOSEABLE: TNullCloseable;
begin
  abInitStatics();
  Result := abValue_NULL_CLOSEABLE;
end;


function TNullCloseable.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TNullCloseable.Create;
begin
  inherited Create;
end;
    

// throws IOException
procedure TNullCloseable.close;
begin
end;

function abConstructTNullCloseable: TObject;
begin
  Result := TNullCloseable.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullCloseable, 'org.allbinary.logic.io.NullCloseable', @abConstructTNullCloseable);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullCloseable.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.io.NullCloseable', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

