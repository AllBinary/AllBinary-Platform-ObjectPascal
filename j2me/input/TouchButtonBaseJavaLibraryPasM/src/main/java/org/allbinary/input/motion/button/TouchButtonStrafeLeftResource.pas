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
unit TouchButtonStrafeLeftResource;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, TouchButtonResource;

type
  {AB:TYPES}
  TTouchButtonStrafeLeftResource = class(TTouchButtonResource)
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
class procedure TTouchButtonStrafeLeftResource.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TTouchButtonStrafeLeftResource.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TTouchButtonStrafeLeftResource.abRead_instance: TTouchButtonResource;
begin
  abInitStatics();
  Result := abValue_instance;
end;

    

class function TTouchButtonStrafeLeftResource.getInstance: TTouchButtonResource;
begin
        Exit(TTouchButtonStrafeLeftResource.instance);
end;
    

constructor TTouchButtonStrafeLeftResource.Create;
begin
        inherited Create('/touch_button_strafe_left_arrow_64_by_64.png', '/touch_button_strafe_left_arrow_hint_64_by_64.png');
end;

function abConstructTTouchButtonStrafeLeftResource: TObject;
begin
  Result := TTouchButtonStrafeLeftResource.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TTouchButtonStrafeLeftResource, 'org.allbinary.input.motion.button.TouchButtonStrafeLeftResource', @abConstructTTouchButtonStrafeLeftResource);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TTouchButtonStrafeLeftResource.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.input.motion.button.TouchButtonStrafeLeftResource', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

