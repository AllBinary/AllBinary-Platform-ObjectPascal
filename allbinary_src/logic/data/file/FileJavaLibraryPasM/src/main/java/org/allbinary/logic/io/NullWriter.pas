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
unit NullWriter;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TNullWriter = class(TWriter)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_WRITER: TNullWriter;
    class function abRead_NULL_WRITER: TNullWriter; static;
    class property NULL_WRITER: TNullWriter read abRead_NULL_WRITER;
    constructor Create;
        procedure write(c: Integer); overload; override;
        procedure write(cbuf: TArray<WideChar>; off: Integer; len: Integer); overload; override;
        procedure write(str: string); overload; override;
        procedure write(str: string; off: Integer; len: Integer); overload; override;
        procedure flush; override;
        procedure close; override;
  end;

implementation

{AB:CODE}
class procedure TNullWriter.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_WRITER := TNullWriter.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullWriter.abRead_NULL_WRITER: TNullWriter;
begin
  abInitStatics();
  Result := abValue_NULL_WRITER;
end;


constructor TNullWriter.Create;
begin
  inherited Create;
end;
    

// throws IOException
procedure TNullWriter.write(c: Integer);
begin
end;
    

// throws IOException
procedure TNullWriter.write(cbuf: TArray<WideChar>; off: Integer; len: Integer);
begin
end;
    

// throws IOException
procedure TNullWriter.write(str: string);
begin
end;
    

// throws IOException
procedure TNullWriter.write(str: string; off: Integer; len: Integer);
begin
end;
    

// throws IOException
procedure TNullWriter.flush;
begin
end;
    

// throws IOException
procedure TNullWriter.close;
begin
end;

function abConstructTNullWriter: TObject;
begin
  Result := TNullWriter.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullWriter, 'org.allbinary.logic.io.NullWriter', @abConstructTNullWriter);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullWriter.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.io.NullWriter', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

