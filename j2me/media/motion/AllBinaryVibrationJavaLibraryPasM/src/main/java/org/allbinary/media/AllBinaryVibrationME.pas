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
// package org.allbinary.media
unit AllBinaryVibrationME;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto;

type
  {AB:TYPES}
  TAllBinaryVibrationME = class(TObject)
  public
    constructor Create;
        procedure vibrate(duration: Integer; type_: Integer; volume: Integer); virtual;
  end;

implementation

{AB:CODE}

constructor TAllBinaryVibrationME.Create;
begin
  inherited Create;
end;
    

procedure TAllBinaryVibrationME.vibrate(duration: Integer; type_: Integer; volume: Integer);
begin
end;

function abConstructTAllBinaryVibrationME: TObject;
begin
  Result := TAllBinaryVibrationME.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TAllBinaryVibrationME, 'org.allbinary.media.AllBinaryVibrationME', @abConstructTAllBinaryVibrationME);
  TJava.ClinitRan;
  {AB:END}

end.

