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
// package org.allbinary.midlet
unit MidletExitProcessorFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, MIDlet, Processor;

type
  {AB:TYPES}
  TMidletExitProcessorFactory = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TMidletExitProcessorFactory;
    class function abRead_instance: TMidletExitProcessorFactory; static;
    class property instance: TMidletExitProcessorFactory read abRead_instance;
    constructor Create;
        class function getInstance: TMidletExitProcessorFactory; static;
        function getExitInstance(midlet_: TMIDlet): TProcessor; virtual;
  end;

implementation
uses
  MidletExitProcessor, AppletUtil, J2MEUtil;


{AB:CODE}
class procedure TMidletExitProcessorFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TMidletExitProcessorFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TMidletExitProcessorFactory.abRead_instance: TMidletExitProcessorFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TMidletExitProcessorFactory.Create;
begin
  inherited Create;
end;
    

class function TMidletExitProcessorFactory.getInstance: TMidletExitProcessorFactory;
begin
        Exit(TMidletExitProcessorFactory.instance);
end;
    

function TMidletExitProcessorFactory.getExitInstance(midlet_: TMIDlet): TProcessor;
begin
        if (TAppletUtil.isAppletLoader(TJava.Box(midlet_))) or (TJ2MEUtil.isJ2ME()) then begin
            Exit(TProcessor.getInstance());
        end else begin
            Exit(TMidletExitProcessor.Create(midlet_));
        end;
end;

function abConstructTMidletExitProcessorFactory: TObject;
begin
  Result := TMidletExitProcessorFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TMidletExitProcessorFactory, 'org.allbinary.midlet.MidletExitProcessorFactory', @abConstructTMidletExitProcessorFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TMidletExitProcessorFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.midlet.MidletExitProcessorFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

