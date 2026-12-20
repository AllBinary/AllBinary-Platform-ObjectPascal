{
 
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
}
// Generated Code Do Not Modify
// package org.allbinary.game.input
unit SelectAdvancedRTSLayerVisitorFactory;

{$mode delphi}{$H+}
{$interfaces corba}
{$modeswitch typehelpers}

interface

uses
  SysUtils, Classes, Math, DateUtils, StrUtils, Character, JavaLang, JavaUtil, JavaIo, JavaNio, JavaAwtEvent, JavaNet, JavaSecurity, JavaxCrypto, Visitor, SelectedRTSLayersPlayerGameInput, SelectRTSLayerVisitorFactoryInterface;

type
  {AB:TYPES}
  TSelectAdvancedRTSLayerVisitorFactory = class(TInterfacedObject, ISelectRTSLayerVisitorFactoryInterface)
  public
    class var abSingletonState: LongInt;
    class procedure abInitStatics; static;
    class var abValue_instance: TSelectAdvancedRTSLayerVisitorFactory;
    class function abRead_instance: TSelectAdvancedRTSLayerVisitorFactory; static;
    class property instance: TSelectAdvancedRTSLayerVisitorFactory read abRead_instance;
    function JavaObject: TObject;
        class function getInstance: TSelectAdvancedRTSLayerVisitorFactory; static;
        constructor Create;
        function create_(selectedRTSLayersPlayerGameInput_: TSelectedRTSLayersPlayerGameInput): TVisitor; virtual;
  end;

implementation
uses
  SelectAdvancedRTSLayerVisitor;


{AB:CODE}
class procedure TSelectAdvancedRTSLayerVisitorFactory.abInitStatics;
begin
  if TJava.BeginClassInit(abSingletonState) then begin
    try
      abValue_instance := TSelectAdvancedRTSLayerVisitorFactory.Create();
      InterlockedExchange(abSingletonState, -1);
    except
      InterlockedExchange(abSingletonState, -2);
      raise;
    end;
  end;
end;

class function TSelectAdvancedRTSLayerVisitorFactory.abRead_instance: TSelectAdvancedRTSLayerVisitorFactory;
begin
  abInitStatics();
  Result := abValue_instance;
end;


function TSelectAdvancedRTSLayerVisitorFactory.JavaObject: TObject;
begin
  Result := Self;
end;
    

class function TSelectAdvancedRTSLayerVisitorFactory.getInstance: TSelectAdvancedRTSLayerVisitorFactory;
begin
        Exit(TSelectAdvancedRTSLayerVisitorFactory.instance);
end;
    

constructor TSelectAdvancedRTSLayerVisitorFactory.Create;
begin
    inherited Create;
end;
    

function TSelectAdvancedRTSLayerVisitorFactory.create_(selectedRTSLayersPlayerGameInput_: TSelectedRTSLayersPlayerGameInput): TVisitor;
begin
        Exit(TSelectAdvancedRTSLayerVisitor.Create(selectedRTSLayersPlayerGameInput_));
end;

function abConstructTSelectAdvancedRTSLayerVisitorFactory: TObject;
begin
  Result := TSelectAdvancedRTSLayerVisitorFactory.Create;
end;

initialization
  {AB:INITIALIZATION}
  TJava.RegisterJavaType(TSelectAdvancedRTSLayerVisitorFactory, 'org.allbinary.game.input.SelectAdvancedRTSLayerVisitorFactory', @abConstructTSelectAdvancedRTSLayerVisitorFactory);
  try
  {$ifndef AB_DESKTOP_ACTIVE_USE}TSelectAdvancedRTSLayerVisitorFactory.abInitStatics();{$endif}
  except
    on JClinitException: TObject do TJava.ClinitLeft('org.allbinary.game.input.SelectAdvancedRTSLayerVisitorFactory', JClinitException);
  end;
  TJava.ClinitRan;
  {AB:END}

end.

