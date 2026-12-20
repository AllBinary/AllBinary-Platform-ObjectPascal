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
// package org.allbinary.game.ai
unit ArtificialIntelligenceInterfaceFactoryInterfaceFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, ABHashtable, BasicArrayList, ArtificialIntelligenceInterfaceFactoryInterface;

type
  {AB:TYPES}
  TArtificialIntelligenceInterfaceFactoryInterfaceFactory = class(TObject)
  public
    list: TBasicArrayList;
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_SINGLETON: TArtificialIntelligenceInterfaceFactoryInterfaceFactory;
    class function abRead_SINGLETON: TArtificialIntelligenceInterfaceFactoryInterfaceFactory; static;
    class property SINGLETON: TArtificialIntelligenceInterfaceFactoryInterfaceFactory read abRead_SINGLETON write abValue_SINGLETON;
    procedure InitFields;
    constructor Create;
        procedure clear; virtual;
        class function getInstance: TArtificialIntelligenceInterfaceFactoryInterfaceFactory; static;
        function getInstanceFromCollection(hashtable: TABHashtable<TObject, TObject>): IArtificialIntelligenceInterfaceFactoryInterface; virtual;
        procedure add(artificialIntelligenceInterfaceFactoryInterface_: IArtificialIntelligenceInterfaceFactoryInterface); virtual;
  end;

implementation
uses
  BasicAI, BasicArrayListD, BasicArrayListUtil;


{AB:CODE}

procedure TArtificialIntelligenceInterfaceFactoryInterfaceFactory.InitFields;
begin
  Self.list := TBasicArrayListUtil.getInstance().getImmutableInstance();
end;
class procedure TArtificialIntelligenceInterfaceFactoryInterfaceFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_SINGLETON := TArtificialIntelligenceInterfaceFactoryInterfaceFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TArtificialIntelligenceInterfaceFactoryInterfaceFactory.abRead_SINGLETON: TArtificialIntelligenceInterfaceFactoryInterfaceFactory;
begin
  abInitStatics();
  Result := abValue_SINGLETON;
end;


constructor TArtificialIntelligenceInterfaceFactoryInterfaceFactory.Create;
begin
  inherited Create;
  InitFields;
end;
    

procedure TArtificialIntelligenceInterfaceFactoryInterfaceFactory.clear;
begin
        Self.list := TBasicArrayListD.Create();
end;
    

class function TArtificialIntelligenceInterfaceFactoryInterfaceFactory.getInstance: TArtificialIntelligenceInterfaceFactoryInterfaceFactory;
begin
        Exit(TArtificialIntelligenceInterfaceFactoryInterfaceFactory.SINGLETON);
end;
    

function TArtificialIntelligenceInterfaceFactoryInterfaceFactory.getInstanceFromCollection(hashtable: TABHashtable<TObject, TObject>): IArtificialIntelligenceInterfaceFactoryInterface;
var
  typeInteger: Integer;
  type_: Integer;
  artificialIntelligenceInterfaceFactoryInterface_: IArtificialIntelligenceInterfaceFactoryInterface;
begin
        typeInteger := TJava.UnboxInt(hashtable.get(TJava.Box(TJava.Box(TBasicAI.ID))));
        type_ := (typeInteger);
        artificialIntelligenceInterfaceFactoryInterface_ := (TJava.ToObject(Self.list.objectArray[(type_) - (1)]) as IArtificialIntelligenceInterfaceFactoryInterface);
        Exit(artificialIntelligenceInterfaceFactoryInterface_);
end;
    

procedure TArtificialIntelligenceInterfaceFactoryInterfaceFactory.add(artificialIntelligenceInterfaceFactoryInterface_: IArtificialIntelligenceInterfaceFactoryInterface);
begin
        Self.list.add(TJava.ToObject(artificialIntelligenceInterfaceFactoryInterface_));
end;

function abConstructTArtificialIntelligenceInterfaceFactoryInterfaceFactory: TObject;
begin
  Result := TArtificialIntelligenceInterfaceFactoryInterfaceFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TArtificialIntelligenceInterfaceFactoryInterfaceFactory, 'org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterfaceFactory', @abConstructTArtificialIntelligenceInterfaceFactoryInterfaceFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TArtificialIntelligenceInterfaceFactoryInterfaceFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterfaceFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

