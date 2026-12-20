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
// package org.allbinary.game.configuration.feature
unit InGameFeatureChoiceGroups;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, ABHashtable, BasicArrayList;

type
  {AB:TYPES}
  TInGameFeatureChoiceGroups = class(TObject)
  public
    hashtable: TABHashtable<TObject, TObject>;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_gameFeatureChoiceGroupsExclusive: TInGameFeatureChoiceGroups;
    class function abRead_gameFeatureChoiceGroupsExclusive: TInGameFeatureChoiceGroups; static;
    class property gameFeatureChoiceGroupsExclusive: TInGameFeatureChoiceGroups read abRead_gameFeatureChoiceGroupsExclusive write abValue_gameFeatureChoiceGroupsExclusive;
    class var abValue_gameFeatureChoiceGroupsMultiple: TInGameFeatureChoiceGroups;
    class function abRead_gameFeatureChoiceGroupsMultiple: TInGameFeatureChoiceGroups; static;
    class property gameFeatureChoiceGroupsMultiple: TInGameFeatureChoiceGroups read abRead_gameFeatureChoiceGroupsMultiple write abValue_gameFeatureChoiceGroupsMultiple;
    procedure InitFields;
        constructor Create;
        class function getExclusiveInstance: TInGameFeatureChoiceGroups; static;
        class function getMultipleInstance: TInGameFeatureChoiceGroups; static;
        function get: TABHashtable<TObject, TObject>; virtual;
        procedure add(name: string; list: TBasicArrayList); virtual;
  end;

implementation
uses
  StdUtil;


{AB:CODE}

procedure TInGameFeatureChoiceGroups.InitFields;
begin
  Self.hashtable := TStdUtil.getInstance().createHashtable();
end;
class procedure TInGameFeatureChoiceGroups.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_gameFeatureChoiceGroupsExclusive := TInGameFeatureChoiceGroups.Create();
      abValue_gameFeatureChoiceGroupsMultiple := TInGameFeatureChoiceGroups.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TInGameFeatureChoiceGroups.abRead_gameFeatureChoiceGroupsExclusive: TInGameFeatureChoiceGroups;
begin
  abInitStatics();
  Result := abValue_gameFeatureChoiceGroupsExclusive;
end;

class function TInGameFeatureChoiceGroups.abRead_gameFeatureChoiceGroupsMultiple: TInGameFeatureChoiceGroups;
begin
  abInitStatics();
  Result := abValue_gameFeatureChoiceGroupsMultiple;
end;

    

constructor TInGameFeatureChoiceGroups.Create;
begin
    inherited Create;
    InitFields;
end;
    

class function TInGameFeatureChoiceGroups.getExclusiveInstance: TInGameFeatureChoiceGroups;
begin
        Exit(TInGameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive);
end;
    

class function TInGameFeatureChoiceGroups.getMultipleInstance: TInGameFeatureChoiceGroups;
begin
        Exit(TInGameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple);
end;
    

function TInGameFeatureChoiceGroups.get: TABHashtable<TObject, TObject>;
begin
        Exit(Self.hashtable);
end;
    

procedure TInGameFeatureChoiceGroups.add(name: string; list: TBasicArrayList);
begin
        Self.hashtable.put(TJava.Box(name), TJava.Box(list));
end;

function abConstructTInGameFeatureChoiceGroups: TObject;
begin
  Result := TInGameFeatureChoiceGroups.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TInGameFeatureChoiceGroups, 'org.allbinary.game.configuration.feature.InGameFeatureChoiceGroups', @abConstructTInGameFeatureChoiceGroups);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TInGameFeatureChoiceGroups.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.configuration.feature.InGameFeatureChoiceGroups', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

