{
 
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.game.input
unit SelectRTSLayerVisitor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Visitor;

type
  {AB:TYPES}
  TSelectRTSLayerVisitor = class(TVisitor)
  public
        constructor Create;
  end;

implementation

{AB:CODE}
    

constructor TSelectRTSLayerVisitor.Create;
begin
    inherited Create;
end;

function abConstructTSelectRTSLayerVisitor: TObject;
begin
  Result := TSelectRTSLayerVisitor.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TSelectRTSLayerVisitor, 'org.allbinary.game.input.SelectRTSLayerVisitor', @abConstructTSelectRTSLayerVisitor);
  TJava.ClinitRan;
  {AB:END}

end.

