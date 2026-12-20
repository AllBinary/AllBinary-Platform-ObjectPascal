{
 
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.view
unit NullEmulatorView;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Displayable, MIDlet, EmulatorViewInterface;

type
  {AB:TYPES}
  TNullEmulatorView = class(TInterfacedObject, IEmulatorViewInterface)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_EMULATOR_VIEW: TNullEmulatorView;
    class function abRead_NULL_EMULATOR_VIEW: TNullEmulatorView; static;
    class property NULL_EMULATOR_VIEW: TNullEmulatorView read abRead_NULL_EMULATOR_VIEW;
    function JavaObject: TObject;
    constructor Create;
        procedure setMidlet(midlet_: TMIDlet); virtual;
        procedure onEmulatorInitComplete(midletActivity: TObject); virtual;
        procedure onSetDisplayable(displayable_: TDisplayable); virtual;
  end;

implementation

{AB:CODE}
class procedure TNullEmulatorView.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_EMULATOR_VIEW := TNullEmulatorView.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullEmulatorView.abRead_NULL_EMULATOR_VIEW: TNullEmulatorView;
begin
  abInitStatics();
  Result := abValue_NULL_EMULATOR_VIEW;
end;


function TNullEmulatorView.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TNullEmulatorView.Create;
begin
  inherited Create;
end;
    

procedure TNullEmulatorView.setMidlet(midlet_: TMIDlet);
begin
end;
    

procedure TNullEmulatorView.onEmulatorInitComplete(midletActivity: TObject);
begin
end;
    

procedure TNullEmulatorView.onSetDisplayable(displayable_: TDisplayable);
begin
end;

function abConstructTNullEmulatorView: TObject;
begin
  Result := TNullEmulatorView.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullEmulatorView, 'org.allbinary.view.NullEmulatorView', @abConstructTNullEmulatorView);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullEmulatorView.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.view.NullEmulatorView', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

