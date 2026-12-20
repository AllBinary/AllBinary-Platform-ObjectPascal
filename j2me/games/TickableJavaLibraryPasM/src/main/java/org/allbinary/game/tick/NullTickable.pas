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
// package org.allbinary.game.tick
unit NullTickable;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryLayerManager, TickableInterface, NamedInterface;

type
  {AB:TYPES}
  TNullTickable = class(TInterfacedObject, ITickableInterface, INamedInterface)
  public
    NAME: string;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TNullTickable;
    class function abRead_SINGLETON: TNullTickable; static;
    class property SINGLETON: TNullTickable read abRead_SINGLETON;
    procedure InitFields;
    function JavaObject: TObject;
    constructor Create;
        class function getInstance: TNullTickable; static;
        procedure processTick(allBinaryLayerManager_: TAllBinaryLayerManager); virtual;
        function getName: string; virtual;
  end;

implementation

{AB:CODE}

procedure TNullTickable.InitFields;
begin
  Self.NAME := 'NulLTickable';
end;
class procedure TNullTickable.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TNullTickable.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullTickable.abRead_SINGLETON: TNullTickable;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;


function TNullTickable.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TNullTickable.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TNullTickable.getInstance: TNullTickable;
begin
        Exit(TNullTickable.SINGLETON);
end;
    

// throws Exception
procedure TNullTickable.processTick(allBinaryLayerManager_: TAllBinaryLayerManager);
begin
end;
    

function TNullTickable.getName: string;
begin
        Exit(Self.NAME);
end;

function abConstructTNullTickable: TObject;
begin
  Result := TNullTickable.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullTickable, 'org.allbinary.game.tick.NullTickable', @abConstructTNullTickable);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullTickable.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.tick.NullTickable', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

