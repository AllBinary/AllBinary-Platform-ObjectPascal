{
 
  AllBinary Open License Version 1 
  Copyright (c) 2007 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.game.input.resource
unit TouchButtonUpgradeResource;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, TouchButtonResource;

type
  {AB:TYPES}
  TTouchButtonUpgradeResource = class(TTouchButtonResource)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TTouchButtonResource;
    class function abRead_instance: TTouchButtonResource; static;
    class property instance: TTouchButtonResource read abRead_instance;
        class function getInstance: TTouchButtonResource; static;
        constructor Create;
  end;

implementation

{AB:CODE}
class procedure TTouchButtonUpgradeResource.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TTouchButtonUpgradeResource.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TTouchButtonUpgradeResource.abRead_instance: TTouchButtonResource;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TTouchButtonUpgradeResource.getInstance: TTouchButtonResource;
begin
        Exit(TTouchButtonUpgradeResource.instance);
end;
    

constructor TTouchButtonUpgradeResource.Create;
begin
        inherited Create('/touch_button_upgrade_64_by_64.png', '/touch_button_upgrade_hint_64_by_64.png');
end;

function abConstructTTouchButtonUpgradeResource: TObject;
begin
  Result := TTouchButtonUpgradeResource.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TTouchButtonUpgradeResource, 'org.allbinary.game.input.resource.TouchButtonUpgradeResource', @abConstructTTouchButtonUpgradeResource);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TTouchButtonUpgradeResource.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.input.resource.TouchButtonUpgradeResource', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

