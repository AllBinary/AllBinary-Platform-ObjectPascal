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
// package org.allbinary.game.layer
unit LevelLayersFinder;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, ABHashtable, BasicArrayList, EnumerationUtil;

type
  {AB:TYPES}
  TLevelLayersFinder = class(TObject)
  public
    enumerationUtil: TEnumerationUtil;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TLevelLayersFinder;
    class function abRead_instance: TLevelLayersFinder; static;
    class property instance: TLevelLayersFinder read abRead_instance;
    procedure InitFields;
    constructor Create;
        class function getInstance: TLevelLayersFinder; static;
        function get(hashtable: TABHashtable<TObject, TObject>): TBasicArrayList; virtual;
  end;

implementation
uses
  ABLayer, SmallIntegerSingletonFactory, BasicArrayListD;


{AB:CODE}

procedure TLevelLayersFinder.InitFields;
begin
  Self.enumerationUtil := TEnumerationUtil.getInstance();
end;
class procedure TLevelLayersFinder.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TLevelLayersFinder.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TLevelLayersFinder.abRead_instance: TLevelLayersFinder;
begin
  abInitStatics();
  Result := abValue_instance;
end;


constructor TLevelLayersFinder.Create;
begin
  inherited Create;
  InitFields;
end;
    

class function TLevelLayersFinder.getInstance: TLevelLayersFinder;
begin
        Exit(TLevelLayersFinder.instance);
end;
    

function TLevelLayersFinder.get(hashtable: TABHashtable<TObject, TObject>): TBasicArrayList;
var
  smallIntegerSingletonFactory_: TSmallIntegerSingletonFactory;
  list: TBasicArrayList;
  enumeration: TObject;
  layerHashtableCanBeNull: TABHashtable<TObject, TObject>;
  integerCanBeNull: Integer;
  cachedIntegerCanBeNull: Integer;
begin
        smallIntegerSingletonFactory_ := TSmallIntegerSingletonFactory.getInstance();
        list := TBasicArrayListD.Create();
        enumeration := hashtable.keys();
        
        
        
        while Self.enumerationUtil.hasMoreElements(enumeration) do begin
            layerHashtableCanBeNull := TABHashtable<TObject, TObject>(TJava.ToObject(hashtable.get(TJava.Box(TJava.Box(Self.enumerationUtil.nextElement(enumeration))))));
            integerCanBeNull := TJava.UnboxInt(layerHashtableCanBeNull.get(TJava.Box(TJava.Box(TABLayer.ID))));
            cachedIntegerCanBeNull := smallIntegerSingletonFactory_.getAt((integerCanBeNull));
            if not (list.contains(TJava.Box(cachedIntegerCanBeNull))) then begin
                list.add(TJava.Box(cachedIntegerCanBeNull));
            end;
        end;
        Exit(list);
end;

function abConstructTLevelLayersFinder: TObject;
begin
  Result := TLevelLayersFinder.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TLevelLayersFinder, 'org.allbinary.game.layer.LevelLayersFinder', @abConstructTLevelLayersFinder);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TLevelLayersFinder.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.layer.LevelLayersFinder', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

