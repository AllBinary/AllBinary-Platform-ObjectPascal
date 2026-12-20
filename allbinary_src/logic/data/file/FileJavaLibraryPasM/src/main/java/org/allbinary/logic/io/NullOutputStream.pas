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
unit NullOutputStream;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TNullOutputStream = class(TOutputStream)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_OUTPUT_STREAM: TNullOutputStream;
    class function abRead_NULL_OUTPUT_STREAM: TNullOutputStream; static;
    class property NULL_OUTPUT_STREAM: TNullOutputStream read abRead_NULL_OUTPUT_STREAM;
    constructor Create;
        procedure write(b: Integer); overload; override;
        procedure write(b: TArray<ShortInt>; off: Integer; len: Integer); overload; override;
        procedure close; override;
  end;

implementation

{AB:CODE}
class procedure TNullOutputStream.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_OUTPUT_STREAM := TNullOutputStream.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullOutputStream.abRead_NULL_OUTPUT_STREAM: TNullOutputStream;
begin
  abInitStatics();
  Result := abValue_NULL_OUTPUT_STREAM;
end;


constructor TNullOutputStream.Create;
begin
  inherited Create;
end;
    

// throws IOException
procedure TNullOutputStream.write(b: Integer);
begin
end;
    

// throws IOException
procedure TNullOutputStream.write(b: TArray<ShortInt>; off: Integer; len: Integer);
begin
end;
    

procedure TNullOutputStream.close;
begin
end;

function abConstructTNullOutputStream: TObject;
begin
  Result := TNullOutputStream.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullOutputStream, 'org.allbinary.logic.io.NullOutputStream', @abConstructTNullOutputStream);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullOutputStream.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.io.NullOutputStream', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

