{
 
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.eclipse.swt.widgets
unit SwtDisplay;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TSwtDisplay = class(TObject)
  public
    constructor Create;
        procedure sleep; virtual;
  end;

implementation

{AB:CODE}

constructor TSwtDisplay.Create;
begin
  inherited Create;
end;
    

procedure TSwtDisplay.sleep;
begin
end;

function abConstructTSwtDisplay: TObject;
begin
  Result := TSwtDisplay.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TSwtDisplay, 'org.eclipse.swt.widgets.Display', @abConstructTSwtDisplay);
  TJava.ClinitRan;
  {AB:END}

end.

