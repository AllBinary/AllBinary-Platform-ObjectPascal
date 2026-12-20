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
// package org.allbinary.game.configuration
unit GameConfigurationSingleton;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, ABHashtable, BasicArrayList, GameConfiguration;

type
  {AB:TYPES}
  TGameConfigurationSingleton = class(TObject)
  public
    list: TBasicArrayList;
    hashtable: TABHashtable<TObject, TObject>;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TGameConfigurationSingleton;
    class function abRead_SINGLETON: TGameConfigurationSingleton; static;
    class property SINGLETON: TGameConfigurationSingleton read abRead_SINGLETON write abValue_SINGLETON;
    procedure InitFields;
        class function getInstance: TGameConfigurationSingleton; static;
        constructor Create;
        function getInstanceByName(name: string): TGameConfiguration; virtual;
        function getOptionsBasicArrayList: TBasicArrayList; virtual;
        procedure add(gameConfiguration_: TGameConfiguration); virtual;
        function getHashtable: TABHashtable<TObject, TObject>; virtual;
  end;

implementation
uses
  StdUtil, BasicArrayListD;


{AB:CODE}

procedure TGameConfigurationSingleton.InitFields;
begin
  
  
end;
class procedure TGameConfigurationSingleton.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TGameConfigurationSingleton.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGameConfigurationSingleton.abRead_SINGLETON: TGameConfigurationSingleton;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;

    

class function TGameConfigurationSingleton.getInstance: TGameConfigurationSingleton;
begin
        Exit(TGameConfigurationSingleton.SINGLETON);
end;
    

constructor TGameConfigurationSingleton.Create;
begin
    inherited Create;
    InitFields;
        Self.list := TBasicArrayListD.Create();
        Self.hashtable := TStdUtil.getInstance().createHashtable();
end;
    

function TGameConfigurationSingleton.getInstanceByName(name: string): TGameConfiguration;
begin
        Exit(TGameConfiguration(TJava.ToObject(Self.hashtable.get(TJava.Box(name)))));
end;
    

function TGameConfigurationSingleton.getOptionsBasicArrayList: TBasicArrayList;
begin
        Exit(Self.list);
end;
    

procedure TGameConfigurationSingleton.add(gameConfiguration_: TGameConfiguration);
begin
        Self.list.add(TJava.Box(gameConfiguration_));
end;
    

function TGameConfigurationSingleton.getHashtable: TABHashtable<TObject, TObject>;
begin
        Exit(Self.hashtable);
end;

function abConstructTGameConfigurationSingleton: TObject;
begin
  Result := TGameConfigurationSingleton.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGameConfigurationSingleton, 'org.allbinary.game.configuration.GameConfigurationSingleton', @abConstructTGameConfigurationSingleton);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGameConfigurationSingleton.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.configuration.GameConfigurationSingleton', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

