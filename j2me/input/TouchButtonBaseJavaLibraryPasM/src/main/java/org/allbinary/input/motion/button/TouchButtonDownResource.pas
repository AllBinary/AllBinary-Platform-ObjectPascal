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
// package org.allbinary.input.motion.button
unit TouchButtonDownResource;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, TouchButtonResource;

type
  {AB:TYPES}
  TTouchButtonDownResource = class(TTouchButtonResource)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TTouchButtonResource;
    class function abRead_instance: TTouchButtonResource; static;
    class property instance: TTouchButtonResource read abRead_instance;
        class function getInstance: TTouchButtonResource; static;
        constructor Create;
  end;

implementation

{AB:CODE}
class procedure TTouchButtonDownResource.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TTouchButtonDownResource.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TTouchButtonDownResource.abRead_instance: TTouchButtonResource;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TTouchButtonDownResource.getInstance: TTouchButtonResource;
begin
        Exit(TTouchButtonDownResource.instance);
end;
    

constructor TTouchButtonDownResource.Create;
begin
        inherited Create('/touch_button_down_arrow_64_by_64.png', '/touch_button_down_arrow_hint_64_by_64.png');
end;

function abConstructTTouchButtonDownResource: TObject;
begin
  Result := TTouchButtonDownResource.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TTouchButtonDownResource, 'org.allbinary.input.motion.button.TouchButtonDownResource', @abConstructTTouchButtonDownResource);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TTouchButtonDownResource.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.input.motion.button.TouchButtonDownResource', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

