{
 
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
unit WaypointInfoHudPaintableSingleton;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, WaypointInfoHudPaintable;

type
  {AB:TYPES}
  TWaypointInfoHudPaintableSingleton = class(TObject)
  public
    class var instance: TWaypointInfoHudPaintable;
    constructor Create;
        class function getInstance: TWaypointInfoHudPaintable; static;
  end;

implementation

{AB:CODE}

constructor TWaypointInfoHudPaintableSingleton.Create;
begin
  inherited Create;
end;
    

class function TWaypointInfoHudPaintableSingleton.getInstance: TWaypointInfoHudPaintable;
begin
        Exit(TWaypointInfoHudPaintableSingleton.instance);
end;

function abConstructTWaypointInfoHudPaintableSingleton: TObject;
begin
  Result := TWaypointInfoHudPaintableSingleton.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TWaypointInfoHudPaintableSingleton, 'org.allbinary.game.layer.waypoint.WaypointInfoHudPaintableSingleton', @abConstructTWaypointInfoHudPaintableSingleton);
  try
  TWaypointInfoHudPaintableSingleton.instance := TWaypointInfoHudPaintable.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.waypoint.WaypointInfoHudPaintableSingleton', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

