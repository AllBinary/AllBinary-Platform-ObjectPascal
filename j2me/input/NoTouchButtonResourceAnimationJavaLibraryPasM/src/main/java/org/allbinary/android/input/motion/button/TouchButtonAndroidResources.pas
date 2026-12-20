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
// package org.allbinary.android.input.motion.button
unit TouchButtonAndroidResources;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Init;

type
  {AB:TYPES}
  TTouchButtonAndroidResources = class(TInit)
  public
    constructor Create;
        procedure init; override;
  end;

implementation

{AB:CODE}

constructor TTouchButtonAndroidResources.Create;
begin
  inherited Create;
end;
    

procedure TTouchButtonAndroidResources.init;
begin
end;

function abConstructTTouchButtonAndroidResources: TObject;
begin
  Result := TTouchButtonAndroidResources.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TTouchButtonAndroidResources, 'org.allbinary.android.input.motion.button.TouchButtonAndroidResources', @abConstructTTouchButtonAndroidResources);
  TJava.ClinitRan;
  {AB:END}

end.

