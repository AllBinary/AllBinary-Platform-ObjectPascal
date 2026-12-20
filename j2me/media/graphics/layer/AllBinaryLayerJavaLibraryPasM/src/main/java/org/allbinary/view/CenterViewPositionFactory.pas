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
// package org.allbinary.view
unit CenterViewPositionFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, CenterStaticViewPositionFactory;

type
  {AB:TYPES}
  TCenterViewPositionFactory = class(TCenterStaticViewPositionFactory)
  public
    constructor Create;
  end;

implementation

{AB:CODE}

constructor TCenterViewPositionFactory.Create;
begin
  inherited Create;
end;

function abConstructTCenterViewPositionFactory: TObject;
begin
  Result := TCenterViewPositionFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TCenterViewPositionFactory, 'org.allbinary.view.CenterViewPositionFactory', @abConstructTCenterViewPositionFactory);
  TJava.ClinitRan;
  {AB:END}

end.

