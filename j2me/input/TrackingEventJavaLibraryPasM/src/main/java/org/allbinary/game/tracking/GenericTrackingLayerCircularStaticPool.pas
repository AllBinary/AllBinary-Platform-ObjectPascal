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
// package org.allbinary.game.tracking
unit GenericTrackingLayerCircularStaticPool;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, AllBinaryLayerCircularPool;

type
  {AB:TYPES}
  TGenericTrackingLayerCircularStaticPool = class(TAllBinaryLayerCircularPool)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TGenericTrackingLayerCircularStaticPool;
    class function abRead_SINGLETON: TGenericTrackingLayerCircularStaticPool; static;
    class property SINGLETON: TGenericTrackingLayerCircularStaticPool read abRead_SINGLETON write abValue_SINGLETON;
        constructor Create;
        class function getInstance: TGenericTrackingLayerCircularStaticPool; overload; static;
  end;

implementation

{AB:CODE}
class procedure TGenericTrackingLayerCircularStaticPool.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TGenericTrackingLayerCircularStaticPool.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGenericTrackingLayerCircularStaticPool.abRead_SINGLETON: TGenericTrackingLayerCircularStaticPool;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;

    

constructor TGenericTrackingLayerCircularStaticPool.Create;
begin
    inherited Create;
end;
    

class function TGenericTrackingLayerCircularStaticPool.getInstance: TGenericTrackingLayerCircularStaticPool;
begin
        Exit(TGenericTrackingLayerCircularStaticPool.SINGLETON);
end;

function abConstructTGenericTrackingLayerCircularStaticPool: TObject;
begin
  Result := TGenericTrackingLayerCircularStaticPool.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGenericTrackingLayerCircularStaticPool, 'org.allbinary.game.tracking.GenericTrackingLayerCircularStaticPool', @abConstructTGenericTrackingLayerCircularStaticPool);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGenericTrackingLayerCircularStaticPool.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.tracking.GenericTrackingLayerCircularStaticPool', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

