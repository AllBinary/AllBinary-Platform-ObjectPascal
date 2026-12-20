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
// package org.allbinary.game.displayable
unit GameLevelDisplayChangeEventListenersFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, DisplayChangeEventListener, BasicArrayList;

type
  {AB:TYPES}
  TGameLevelDisplayChangeEventListenersFactory = class(TObject)
  public
    list: TBasicArrayList;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TGameLevelDisplayChangeEventListenersFactory;
    class function abRead_instance: TGameLevelDisplayChangeEventListenersFactory; static;
    class property instance: TGameLevelDisplayChangeEventListenersFactory read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TGameLevelDisplayChangeEventListenersFactory; static;
        procedure add(displayChangeEventListener_: IDisplayChangeEventListener);
        procedure clear;
  end;

implementation
uses
  DisplayChangeEventHandler, BasicEventHandler, BasicArrayListD, EventListenerInterface;


{AB:CODE}

procedure TGameLevelDisplayChangeEventListenersFactory.InitFields;
begin
  Self.list := TBasicArrayListD.Create();
end;
class procedure TGameLevelDisplayChangeEventListenersFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TGameLevelDisplayChangeEventListenersFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGameLevelDisplayChangeEventListenersFactory.abRead_instance: TGameLevelDisplayChangeEventListenersFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TGameLevelDisplayChangeEventListenersFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TGameLevelDisplayChangeEventListenersFactory.getInstance: TGameLevelDisplayChangeEventListenersFactory;
begin
        Exit(TGameLevelDisplayChangeEventListenersFactory.instance);
end;
    

procedure TGameLevelDisplayChangeEventListenersFactory.add(displayChangeEventListener_: IDisplayChangeEventListener);
begin
        Self.list.add(TJava.ToObject(displayChangeEventListener_));
        TDisplayChangeEventHandler.getInstance().addListenerInterface((TJava.ToObject(displayChangeEventListener_) as IEventListenerInterface));
end;
    

procedure TGameLevelDisplayChangeEventListenersFactory.clear;
var
  displayChangeEventHandler_: TBasicEventHandler;
  displayChangeEventListener_: IDisplayChangeEventListener;
  index: Integer;
begin
        displayChangeEventHandler_ := TDisplayChangeEventHandler.getInstance();
        
        index := Self.list.size();
        while (TJava.PreDec(index)) >= (0) do begin
            displayChangeEventListener_ := (TJava.ToObject(Self.list.objectArray[index]) as IDisplayChangeEventListener);
            displayChangeEventHandler_.removeListener(displayChangeEventListener_);
        end;
        Self.list.clear();
end;

function abConstructTGameLevelDisplayChangeEventListenersFactory: TObject;
begin
  Result := TGameLevelDisplayChangeEventListenersFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGameLevelDisplayChangeEventListenersFactory, 'org.allbinary.game.displayable.GameLevelDisplayChangeEventListenersFactory', @abConstructTGameLevelDisplayChangeEventListenersFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGameLevelDisplayChangeEventListenersFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.displayable.GameLevelDisplayChangeEventListenersFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

