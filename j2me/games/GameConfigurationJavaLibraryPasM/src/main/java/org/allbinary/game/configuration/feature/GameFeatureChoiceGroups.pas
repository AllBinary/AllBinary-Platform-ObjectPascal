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
unit GameFeatureChoiceGroups;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, ABHashtable, BasicArrayList;

type
  {AB:TYPES}
  TGameFeatureChoiceGroups = class(TObject)
  public
    hashtable: TABHashtable<TObject, TObject>;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_gameFeatureChoiceGroupsExclusive: TGameFeatureChoiceGroups;
    class function abRead_gameFeatureChoiceGroupsExclusive: TGameFeatureChoiceGroups; static;
    class property gameFeatureChoiceGroupsExclusive: TGameFeatureChoiceGroups read abRead_gameFeatureChoiceGroupsExclusive write abValue_gameFeatureChoiceGroupsExclusive;
    class var abValue_gameFeatureChoiceGroupsMultiple: TGameFeatureChoiceGroups;
    class function abRead_gameFeatureChoiceGroupsMultiple: TGameFeatureChoiceGroups; static;
    class property gameFeatureChoiceGroupsMultiple: TGameFeatureChoiceGroups read abRead_gameFeatureChoiceGroupsMultiple write abValue_gameFeatureChoiceGroupsMultiple;
    procedure InitFields;
        constructor Create;
        class function getExclusiveInstance: TGameFeatureChoiceGroups; static;
        class function getMultipleInstance: TGameFeatureChoiceGroups; static;
        function get: TABHashtable<TObject, TObject>; virtual;
        procedure add(name: string; list: TBasicArrayList); virtual;
  end;

implementation
uses
  StdUtil;


{AB:CODE}

procedure TGameFeatureChoiceGroups.InitFields;
begin
  Self.hashtable := TStdUtil.getInstance().createHashtable();
end;
class procedure TGameFeatureChoiceGroups.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_gameFeatureChoiceGroupsExclusive := TGameFeatureChoiceGroups.Create();
      abValue_gameFeatureChoiceGroupsMultiple := TGameFeatureChoiceGroups.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TGameFeatureChoiceGroups.abRead_gameFeatureChoiceGroupsExclusive: TGameFeatureChoiceGroups;
begin
  abInitStatics();
  Result := abValue_gameFeatureChoiceGroupsExclusive;
end;

class function TGameFeatureChoiceGroups.abRead_gameFeatureChoiceGroupsMultiple: TGameFeatureChoiceGroups;
begin
  abInitStatics();
  Result := abValue_gameFeatureChoiceGroupsMultiple;
end;

    

constructor TGameFeatureChoiceGroups.Create;
begin
    inherited Create;
    InitFields;
end;
    

class function TGameFeatureChoiceGroups.getExclusiveInstance: TGameFeatureChoiceGroups;
begin
        Exit(TGameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive);
end;
    

class function TGameFeatureChoiceGroups.getMultipleInstance: TGameFeatureChoiceGroups;
begin
        Exit(TGameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple);
end;
    

function TGameFeatureChoiceGroups.get: TABHashtable<TObject, TObject>;
begin
        Exit(Self.hashtable);
end;
    

procedure TGameFeatureChoiceGroups.add(name: string; list: TBasicArrayList);
begin
        Self.hashtable.put(TJava.Box(name), TJava.Box(list));
end;

function abConstructTGameFeatureChoiceGroups: TObject;
begin
  Result := TGameFeatureChoiceGroups.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TGameFeatureChoiceGroups, 'org.allbinary.game.configuration.feature.GameFeatureChoiceGroups', @abConstructTGameFeatureChoiceGroups);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TGameFeatureChoiceGroups.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.configuration.feature.GameFeatureChoiceGroups', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

