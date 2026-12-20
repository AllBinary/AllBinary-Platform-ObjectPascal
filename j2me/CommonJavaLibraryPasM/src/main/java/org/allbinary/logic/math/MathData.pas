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
// package org.allbinary.logic.math
unit MathData;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TMathData = class(TObject)
  public
    EQUALS: string;
    PLUS: string;
    GREATER_THAN: string;
    MINUS: string;
    DIVIDE: string;
    MULTIPLY: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TMathData;
    class function abRead_instance: TMathData; static;
    class property instance: TMathData read abRead_instance;
    procedure InitFields;
        class function getInstance: TMathData; static;
        constructor Create;
  end;

implementation
uses
  CommonPhoneStrings, CommonSeps;


{AB:CODE}

procedure TMathData.InitFields;
begin
  
  Self.PLUS := '+';
  Self.GREATER_THAN := '>';
  
  
  
end;
class procedure TMathData.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TMathData.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TMathData.abRead_instance: TMathData;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TMathData.getInstance: TMathData;
begin
        Exit(TMathData.instance);
end;
    

constructor TMathData.Create;
var
  commonSeps_: TCommonSeps;
begin
    inherited Create;
    InitFields;
        commonSeps_ := TCommonSeps.getInstance();
        Self.EQUALS := commonSeps_.EQUALS;
        Self.MINUS := commonSeps_.DASH;
        Self.DIVIDE := commonSeps_.FORWARD_SLASH;
        Self.MULTIPLY := TCommonPhoneStrings.getInstance().STAR;
end;

function abConstructTMathData: TObject;
begin
  Result := TMathData.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TMathData, 'org.allbinary.logic.math.MathData', @abConstructTMathData);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TMathData.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.logic.math.MathData', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

