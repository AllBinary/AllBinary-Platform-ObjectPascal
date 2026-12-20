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
// package org.allbinary.math
unit AngleIncrementInfoFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AngleIncrementInfo;

type
  {AB:TYPES}
  TAngleIncrementInfoFactory = class(TObject)
  public
    angleIncrementInfo: TArray<TAngleIncrementInfo>;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TAngleIncrementInfoFactory;
    class function abRead_instance: TAngleIncrementInfoFactory; static;
    class property instance: TAngleIncrementInfoFactory read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TAngleIncrementInfoFactory; static;
        function getAt(angleIncrement: SmallInt): TAngleIncrementInfo; virtual;
  end;

implementation
uses
  AngleFactory;


{AB:CODE}

procedure TAngleIncrementInfoFactory.InitFields;
begin
  Self.angleIncrementInfo := TJava.NewArray<TAngleIncrementInfo>(Integer(TJava.ToIntegral(TAngleFactory.getInstance().TOTAL_ANGLE)));
end;
class procedure TAngleIncrementInfoFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TAngleIncrementInfoFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TAngleIncrementInfoFactory.abRead_instance: TAngleIncrementInfoFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TAngleIncrementInfoFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TAngleIncrementInfoFactory.getInstance: TAngleIncrementInfoFactory;
begin
        Exit(TAngleIncrementInfoFactory.instance);
end;
    

function TAngleIncrementInfoFactory.getAt(angleIncrement: SmallInt): TAngleIncrementInfo;
var
  halfAngleIncrement: Integer;
  angleIncrementInfo_: TAngleIncrementInfo;
  angleIncrementInfoCanBeNull: TAngleIncrementInfo;
begin
        halfAngleIncrement := (TJava.SignedRightShift(Integer(angleIncrement), 1));
        
        angleIncrementInfoCanBeNull := Self.angleIncrementInfo[halfAngleIncrement];
        if (angleIncrementInfoCanBeNull) = (nil) then begin
            angleIncrementInfo_ := TAngleIncrementInfo.Create(angleIncrement);
            Self.angleIncrementInfo[halfAngleIncrement] := angleIncrementInfo_;
            Exit(angleIncrementInfo_);
        end else begin
            angleIncrementInfo_ := angleIncrementInfoCanBeNull;
        end;
        Exit(angleIncrementInfo_);
end;

function abConstructTAngleIncrementInfoFactory: TObject;
begin
  Result := TAngleIncrementInfoFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TAngleIncrementInfoFactory, 'org.allbinary.math.AngleIncrementInfoFactory', @abConstructTAngleIncrementInfoFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TAngleIncrementInfoFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.math.AngleIncrementInfoFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

