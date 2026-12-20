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
// package org.allbinary.logic.java
unit FileExtensionData;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TFileExtensionData = class(TObject)
  public
    DOT_JAVA_SOURCE: string;
    JAVA_SOURCE: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TFileExtensionData;
    class function abRead_instance: TFileExtensionData; static;
    class property instance: TFileExtensionData read abRead_instance;
    procedure InitFields;
        class function getInstance: TFileExtensionData; static;
        constructor Create;
  end;

implementation

{AB:CODE}

procedure TFileExtensionData.InitFields;
begin
  Self.DOT_JAVA_SOURCE := '.java';
  Self.JAVA_SOURCE := 'java';
end;
class procedure TFileExtensionData.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TFileExtensionData.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TFileExtensionData.abRead_instance: TFileExtensionData;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TFileExtensionData.getInstance: TFileExtensionData;
begin
        Exit(TFileExtensionData.instance);
end;
    

constructor TFileExtensionData.Create;
begin
    inherited Create;
    InitFields;
end;

function abConstructTFileExtensionData: TObject;
begin
  Result := TFileExtensionData.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TFileExtensionData, 'org.allbinary.logic.java.FileExtensionData', @abConstructTFileExtensionData);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TFileExtensionData.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.java.FileExtensionData', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

