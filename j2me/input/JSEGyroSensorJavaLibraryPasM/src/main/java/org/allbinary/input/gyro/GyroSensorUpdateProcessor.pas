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
// package org.allbinary.input.gyro
unit GyroSensorUpdateProcessor;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Processor;

type
  {AB:TYPES}
  TGyroSensorUpdateProcessor = class(TProcessor)
  public
    constructor Create;
        procedure process; override;
  end;

implementation

{AB:CODE}

constructor TGyroSensorUpdateProcessor.Create;
begin
  inherited Create;
end;
    

// throws Exception
procedure TGyroSensorUpdateProcessor.process;
begin
end;

function abConstructTGyroSensorUpdateProcessor: TObject;
begin
  Result := TGyroSensorUpdateProcessor.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGyroSensorUpdateProcessor, 'org.allbinary.input.gyro.GyroSensorUpdateProcessor', @abConstructTGyroSensorUpdateProcessor);
  TJava.ClinitRan;
  {AB:END}

end.

