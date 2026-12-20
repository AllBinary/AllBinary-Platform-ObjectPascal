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
// package org.allbinary.graphics.displayable.screen
unit ScreenRepaintProcessorFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Displayable, Processor;

type
  {AB:TYPES}
  TScreenRepaintProcessorFactory = class(TObject)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TScreenRepaintProcessorFactory;
    class function abRead_instance: TScreenRepaintProcessorFactory; static;
    class property instance: TScreenRepaintProcessorFactory read abRead_instance;
        class function getInstance: TScreenRepaintProcessorFactory; static;
        constructor Create;
        function create_(displayable_: TDisplayable): TProcessor; virtual;
  end;

implementation
uses
  ScreenRepaintProcessor, J2MEUtil;


{AB:CODE}
class procedure TScreenRepaintProcessorFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TScreenRepaintProcessorFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TScreenRepaintProcessorFactory.abRead_instance: TScreenRepaintProcessorFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TScreenRepaintProcessorFactory.getInstance: TScreenRepaintProcessorFactory;
begin
        Exit(TScreenRepaintProcessorFactory.instance);
end;
    

constructor TScreenRepaintProcessorFactory.Create;
begin
    inherited Create;
end;
    

function TScreenRepaintProcessorFactory.create_(displayable_: TDisplayable): TProcessor;
begin
        if not (TJ2MEUtil.isJ2ME()) then begin
            Exit(TScreenRepaintProcessor.Create(displayable_));
        end else begin
            Exit(TProcessor.getInstance());
        end;
end;

function abConstructTScreenRepaintProcessorFactory: TObject;
begin
  Result := TScreenRepaintProcessorFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TScreenRepaintProcessorFactory, 'org.allbinary.graphics.displayable.screen.ScreenRepaintProcessorFactory', @abConstructTScreenRepaintProcessorFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TScreenRepaintProcessorFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.graphics.displayable.screen.ScreenRepaintProcessorFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

