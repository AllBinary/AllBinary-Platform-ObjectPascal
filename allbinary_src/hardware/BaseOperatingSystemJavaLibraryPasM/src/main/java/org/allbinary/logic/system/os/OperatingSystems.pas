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
// package org.allbinary.logic.system.os
unit OperatingSystems;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TOperatingSystems = class(TObject)
  public
    LINUX: string;
    WINDOWS: string;
    SOLARIS: string;
    WINDOWS2000: string;
    WINDOWS_NT: string;
    WINDOWS_10: string;
    WINDOWS_11: string;
    WINDOWS_VISTA: string;
    WINDOWS_XP: string;
    ANDROID: string;
    HARMONY: string;
    unknownSpecificOSAllowed: Boolean;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TOperatingSystems;
    class function abRead_instance: TOperatingSystems; static;
    class property instance: TOperatingSystems read abRead_instance;
    procedure InitFields;
        constructor Create;
        function isUnknownSpecificOSAllowed: Boolean; virtual;
        procedure setUnknownSpecificOSAllowed(aUnknownSpecificOSAllowed: Boolean); virtual;
        class function getInstance: TOperatingSystems; static;
  end;

implementation

{AB:CODE}

procedure TOperatingSystems.InitFields;
begin
  Self.LINUX := 'Linux';
  Self.WINDOWS := 'Windows';
  Self.SOLARIS := 'Solaris';
  Self.WINDOWS2000 := 'Windows 2000';
  Self.WINDOWS_NT := 'Windows NT';
  Self.WINDOWS_10 := 'Windows 10';
  Self.WINDOWS_11 := 'Windows 11';
  Self.WINDOWS_VISTA := 'Windows Vista';
  Self.WINDOWS_XP := 'Windows XP';
  Self.ANDROID := Self.LINUX;
  Self.HARMONY := 'HarmonyOS';
  Self.unknownSpecificOSAllowed := True;
end;
class procedure TOperatingSystems.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TOperatingSystems.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TOperatingSystems.abRead_instance: TOperatingSystems;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

constructor TOperatingSystems.Create;
begin
    inherited Create;
    InitFields;
end;
    

function TOperatingSystems.isUnknownSpecificOSAllowed: Boolean;
begin
        Exit(Self.unknownSpecificOSAllowed);
end;
    

procedure TOperatingSystems.setUnknownSpecificOSAllowed(aUnknownSpecificOSAllowed: Boolean);
begin
        Self.unknownSpecificOSAllowed := aUnknownSpecificOSAllowed;
end;
    

class function TOperatingSystems.getInstance: TOperatingSystems;
begin
        Exit(TOperatingSystems.instance);
end;

function abConstructTOperatingSystems: TObject;
begin
  Result := TOperatingSystems.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TOperatingSystems, 'org.allbinary.logic.system.os.OperatingSystems', @abConstructTOperatingSystems);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TOperatingSystems.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.system.os.OperatingSystems', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

