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
// package org.allbinary.logic.io.file
unit FilePathData;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TFilePathData = class(TObject)
  public
    SEPARATORCHAR: WideChar;
    PATH_START: string;
    class var instance: TFilePathData;
    procedure InitFields;
        class function getInstance: TFilePathData; static;
        constructor Create;
  end;

implementation

{AB:CODE}

procedure TFilePathData.InitFields;
begin
  Self.SEPARATORCHAR := PathDelim;
  Self.PATH_START := string(PathDelim);
end;
    

class function TFilePathData.getInstance: TFilePathData;
begin
        Exit(TFilePathData.instance);
end;
    

constructor TFilePathData.Create;
begin
    inherited Create;
    InitFields;
        if (PathDelim) = ('\') then begin
            Self.PATH_START := (string(PathDelim)) + (string(PathDelim));
        end;
end;

initialization
  {AB:INITIALIZATION}
  try
  TFilePathData.instance := TFilePathData.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.io.file.FilePathData', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

