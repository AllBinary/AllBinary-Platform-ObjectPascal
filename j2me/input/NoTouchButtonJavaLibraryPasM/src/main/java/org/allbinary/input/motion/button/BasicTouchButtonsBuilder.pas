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
// package org.allbinary.input.motion.button
unit BasicTouchButtonsBuilder;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, LogUtil, BasicArrayList, BaseTouchInput;

type
  {AB:TYPES}
  TBasicTouchButtonsBuilder = class(TBaseTouchInput)
  public
    logUtil: TLogUtil;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TBasicTouchButtonsBuilder;
    class function abRead_SINGLETON: TBasicTouchButtonsBuilder; static;
    class property SINGLETON: TBasicTouchButtonsBuilder read abRead_SINGLETON;
    procedure InitFields;
    constructor Create;
        class function getInstance: TBaseTouchInput; static;
        function getList: TBasicArrayList; override;
  end;

implementation
uses
  CommonStrings, BasicArrayListD, BasicArrayListUtil;


{AB:CODE}

procedure TBasicTouchButtonsBuilder.InitFields;
begin
  Self.logUtil := TLogUtil.getInstance();
end;
class procedure TBasicTouchButtonsBuilder.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TBasicTouchButtonsBuilder.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TBasicTouchButtonsBuilder.abRead_SINGLETON: TBasicTouchButtonsBuilder;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;


constructor TBasicTouchButtonsBuilder.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TBasicTouchButtonsBuilder.getInstance: TBaseTouchInput;
begin
        Exit(TBasicTouchButtonsBuilder.SINGLETON);
end;
    

function TBasicTouchButtonsBuilder.getList: TBasicArrayList;
var
  list: TBasicArrayList;
begin
        try
            Self.logUtil.putF(Self.commonStrings.START, TJava.Box(Self), Self.commonStrings.GET_LIST);
            list := TBasicArrayListD.Create();
            Exit(list);
        except
            on e: SysUtils.Exception do begin
            Self.logUtil.put(Self.commonStrings.EXCEPTION, TJava.Box(Self), Self.commonStrings.GET_LIST, TJava.Box(e));
            Exit(TBasicArrayListUtil.getInstance().getImmutableInstance());
            end;
        end;
end;

function abConstructTBasicTouchButtonsBuilder: TObject;
begin
  Result := TBasicTouchButtonsBuilder.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TBasicTouchButtonsBuilder, 'org.allbinary.input.motion.button.BasicTouchButtonsBuilder', @abConstructTBasicTouchButtonsBuilder);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TBasicTouchButtonsBuilder.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.input.motion.button.BasicTouchButtonsBuilder', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

