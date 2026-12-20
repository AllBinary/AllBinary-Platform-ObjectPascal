{
 
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.game.physics.velocity
unit NoDragVelocityBehavior;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, VelocityBehaviorBase;

type
  {AB:TYPES}
  TNoDragVelocityBehavior = class(TVelocityBehaviorBase)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TNoDragVelocityBehavior;
    class function abRead_instance: TNoDragVelocityBehavior; static;
    class property instance: TNoDragVelocityBehavior read abRead_instance;
    constructor Create;
  end;

implementation

{AB:CODE}
class procedure TNoDragVelocityBehavior.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TNoDragVelocityBehavior.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TNoDragVelocityBehavior.abRead_instance: TNoDragVelocityBehavior;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TNoDragVelocityBehavior.Create;
begin
  inherited Create;
end;

function abConstructTNoDragVelocityBehavior: TObject;
begin
  Result := TNoDragVelocityBehavior.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TNoDragVelocityBehavior, 'org.allbinary.game.physics.velocity.NoDragVelocityBehavior', @abConstructTNoDragVelocityBehavior);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TNoDragVelocityBehavior.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.physics.velocity.NoDragVelocityBehavior', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

