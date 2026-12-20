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
// package org.allbinary.game.layer.geological.resources
unit GeologicalResourceInfoHudPaintableSingleton;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, GeologicalResourceInfoHudPaintable;

type
  {AB:TYPES}
  TGeologicalResourceInfoHudPaintableSingleton = class(TObject)
  public
    class var instance: TGeologicalResourceInfoHudPaintable;
    constructor Create;
        class function getInstance: TGeologicalResourceInfoHudPaintable; static;
  end;

implementation

{AB:CODE}

constructor TGeologicalResourceInfoHudPaintableSingleton.Create;
begin
  inherited Create;
end;
    

class function TGeologicalResourceInfoHudPaintableSingleton.getInstance: TGeologicalResourceInfoHudPaintable;
begin
        Exit(TGeologicalResourceInfoHudPaintableSingleton.instance);
end;

function abConstructTGeologicalResourceInfoHudPaintableSingleton: TObject;
begin
  Result := TGeologicalResourceInfoHudPaintableSingleton.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGeologicalResourceInfoHudPaintableSingleton, 'org.allbinary.game.layer.geological.resources.GeologicalResourceInfoHudPaintableSingleton', @abConstructTGeologicalResourceInfoHudPaintableSingleton);
  try
  TGeologicalResourceInfoHudPaintableSingleton.instance := TGeologicalResourceInfoHudPaintable.Create();
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.geological.resources.GeologicalResourceInfoHudPaintableSingleton', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

