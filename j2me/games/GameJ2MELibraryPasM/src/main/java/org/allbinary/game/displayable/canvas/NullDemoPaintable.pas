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
// package org.allbinary.game.displayable.canvas
unit NullDemoPaintable;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, DemoPaintableInterface;

type
  {AB:TYPES}
  TNullDemoPaintable = class(TInterfacedObject, IDemoPaintableInterface)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_NULL_DEMO_PAINTABLE: TNullDemoPaintable;
    class function abRead_NULL_DEMO_PAINTABLE: TNullDemoPaintable; static;
    class property NULL_DEMO_PAINTABLE: TNullDemoPaintable read abRead_NULL_DEMO_PAINTABLE;
    function JavaObject: TObject;
    constructor Create;
        procedure showGamePaintable; virtual;
  end;

implementation

{AB:CODE}
class procedure TNullDemoPaintable.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_NULL_DEMO_PAINTABLE := TNullDemoPaintable.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNullDemoPaintable.abRead_NULL_DEMO_PAINTABLE: TNullDemoPaintable;
begin
  abInitStatics();
  Result := abValue_NULL_DEMO_PAINTABLE;
end;


function TNullDemoPaintable.JavaObject: TObject;
begin
  Result := Self;
end;

constructor TNullDemoPaintable.Create;
begin
  inherited Create;
end;
    

procedure TNullDemoPaintable.showGamePaintable;
begin
end;

function abConstructTNullDemoPaintable: TObject;
begin
  Result := TNullDemoPaintable.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNullDemoPaintable, 'org.allbinary.game.displayable.canvas.NullDemoPaintable', @abConstructTNullDemoPaintable);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNullDemoPaintable.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.displayable.canvas.NullDemoPaintable', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

